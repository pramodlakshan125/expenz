import 'package:expenz/core/constants/app_colors.dart';
import 'package:expenz/features/analytics/presentation/analytics_screen.dart';
import 'package:expenz/features/home/presentation/home_screen.dart';
import 'package:expenz/features/profile/presentation/profile_screen.dart';
import 'package:expenz/features/transactions/data/transaction_service.dart';
import 'package:expenz/features/transactions/models/transaction_model.dart';
import 'package:expenz/features/transactions/presentation/add_new_page.dart';
import 'package:expenz/features/transactions/presentation/transaction_page.dart';
import 'package:expenz/shared/widgets/custom_nav_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  late var _transactions = TransactionService().watch();

  void _retryTransactions() {
    setState(() => _transactions = TransactionService().watch());
  }

  Widget _transactionError(Object error) {
    final message = switch (error) {
      FirebaseException(code: 'permission-denied') =>
        'Your account cannot access transactions. Check the Firestore access rules.',
      FirebaseException(code: 'unauthenticated') =>
        'Your session has expired. Please sign in again.',
      FirebaseException(code: 'unavailable') =>
        'Transactions are temporarily unavailable. Check your connection and try again.',
      _ => 'Could not load transactions. Please try again.',
    };
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.cloud_off_rounded,
                size: 40,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: 16),
              Text(message, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _retryTransactions,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _add([TransactionType type = TransactionType.expense]) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => AddNewPage(initialType: type)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<TransactionModel>>(
      stream: _transactions,
      builder: (context, snapshot) {
        final transactions = snapshot.data ?? <TransactionModel>[];
        final pages = [
          snapshot.hasError
              ? _transactionError(snapshot.error!)
              : snapshot.connectionState == ConnectionState.waiting
              ? const Center(child: CircularProgressIndicator())
              : HomeScreen(
                  isActive: _currentIndex == 0,
                  userName:
                      FirebaseAuth.instance.currentUser?.displayName ?? '',
                  transactions: transactions,
                  onAddExpense: () => _add(),
                  onAddIncome: () => _add(TransactionType.income),
                  onSeeAll: () => setState(() => _currentIndex = 1),
                  onInsights: () => setState(() => _currentIndex = 2),
                ),
          TransactionPage(
            transactions: transactions,
            loading: snapshot.connectionState == ConnectionState.waiting,
            hasError: snapshot.hasError,
          ),
          snapshot.hasError
              ? _transactionError(snapshot.error!)
              : snapshot.connectionState == ConnectionState.waiting
              ? const Center(child: CircularProgressIndicator())
              : AnalyticsScreen(transactions: transactions),
          const Profile(),
        ];
        return Scaffold(
          body: IndexedStack(index: _currentIndex, children: pages),
          floatingActionButton: FloatingActionButton(
            onPressed: () => _add(),
            tooltip: 'Add transaction',
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: const CircleBorder(),
            child: const Icon(Icons.add),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: CustomBottomNav(
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
          ),
        );
      },
    );
  }
}
