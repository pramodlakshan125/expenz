import 'package:expenz/features/home/presentation/widgets/home_header.dart';
import 'package:expenz/features/home/presentation/widgets/quick_actions_row.dart';
import 'package:expenz/features/home/presentation/widgets/recent_transactions.dart';
import 'package:expenz/features/transactions/data/dummy_transactions.dart';
import 'package:expenz/features/transactions/models/transaction_model.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final String userName;
  final bool isActive;
  final List<TransactionModel> transactions;
  final VoidCallback? onAddExpense;
  final VoidCallback? onAddIncome;
  final VoidCallback? onSeeAll;
  final VoidCallback? onGoals;
  final VoidCallback? onInsights;

  const HomeScreen({
    super.key,
    this.userName = '',
    this.isActive = true,
    this.transactions = const [],
    this.onAddExpense,
    this.onAddIncome,
    this.onSeeAll,
    this.onGoals,
    this.onInsights,
  });

  @override
  Widget build(BuildContext context) {
    final items = transactions.isEmpty ? DummyTransactions.list : transactions;
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            HomeHeader(userName: userName, hasNotification: true),
            const SizedBox(height: 24),
            QuickActionsRow(
              onAddExpense: onAddExpense,
              onAddIncome: onAddIncome,
              onGoals: onGoals,
              onInsights: onInsights,
            ),
            const SizedBox(height: 24),
            RecentTransactions(
              transactions: items,
              maxItems: 4,
              onSeeAll: onSeeAll,
            ),
          ],
        ),
      ),
    );
  }
}
