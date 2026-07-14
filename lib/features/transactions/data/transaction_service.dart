import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expenz/features/transactions/models/transaction_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class TransactionService {
  static final _errors = StreamController<Object>.broadcast();
  static Stream<Object> get writeErrors => _errors.stream;

  final FirebaseFirestore? _firestore;
  final FirebaseAuth? _auth;

  TransactionService({FirebaseFirestore? firestore, FirebaseAuth? auth})
    : _firestore = firestore,
      _auth = auth;

  /// Firestore updates its local cache immediately; do not wait for its server
  /// acknowledgement in an offline UI. Keep listening for rejected writes.
  void queue(TransactionModel transaction) {
    unawaited(
      add(transaction).catchError((Object error, StackTrace stack) {
        _errors.add(error);
      }),
    );
  }

  CollectionReference<Map<String, dynamic>> get _collection {
    final user = (_auth ?? FirebaseAuth.instance).currentUser;
    if (user == null) throw StateError('Please sign in to save transactions.');
    return (_firestore ?? FirebaseFirestore.instance)
        .collection('users')
        .doc(user.uid)
        .collection('transactions');
  }

  Stream<List<TransactionModel>> watch() => _collection
      .orderBy('date', descending: true)
      .snapshots()
      .map(
        (snapshot) => snapshot.docs.map((doc) {
          final data = doc.data();
          return TransactionModel(
            id: doc.id,
            title: data['title'] as String,
            category: data['category'] as String,
            amount: (data['amount'] as num).toDouble(),
            date: (data['date'] as Timestamp).toDate(),
            type: data['type'] == 'income'
                ? TransactionType.income
                : TransactionType.expense,
            accountId: data['accountId'] as String?,
          );
        }).toList(),
      );

  Future<void> add(TransactionModel transaction) {
    final title = transaction.title.trim();
    final category = transaction.category.trim();
    if (title.isEmpty) {
      return Future.error(ArgumentError('Transaction title cannot be empty.'));
    }
    if (category.isEmpty) {
      return Future.error(
        ArgumentError('Transaction category cannot be empty.'),
      );
    }
    if (!transaction.amount.isFinite || transaction.amount <= 0) {
      return Future.error(
        ArgumentError('Transaction amount must be a positive number.'),
      );
    }
    return _collection.doc(transaction.id).set({
      'title': title,
      'category': category,
      'amount': transaction.amount,
      'date': Timestamp.fromDate(transaction.date),
      'type': transaction.type.name,
      if (transaction.accountId != null) 'accountId': transaction.accountId,
    });
  }
}
