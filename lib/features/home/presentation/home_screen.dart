import 'package:expenz/features/goals/presentation/goals_page.dart';
import 'package:expenz/features/transactions/models/transaction_model.dart';
import 'package:expenz/features/budget/presentation/widgets/budget_home_section.dart';
import 'package:expenz/features/home/presentation/widgets/home_header.dart';
import 'package:expenz/features/home/presentation/widgets/quick_actions_row.dart';
import 'package:expenz/features/home/presentation/widgets/recent_transactions.dart';
import 'package:flutter/material.dart';

/// The Home tab. It only places the pieces.
/// Each piece lives in its own file in widgets/home/.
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
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            // Step 4: header
            HomeHeader(userName: userName, hasNotification: true),
            SizedBox(height: 24),

            BudgetHomeSection(isActive: isActive),
            SizedBox(height: 24),

            // Step 6: quick actions
            QuickActionsRow(
              onAddExpense: onAddExpense,
              onAddIncome: onAddIncome,
              onGoals: onGoals,
              onInsights: onInsights,
            ),
            SizedBox(height: 24),

            // Recent saved transactions
            RecentTransactions(
              transactions: transactions,
              maxItems: 4,
              onSeeAll: onSeeAll,
            ),
            SizedBox(height: 24),
            GoalsSection(preview: true, onSeeMore: onGoals),
          ],
        ),
      ),
    );
  }
}
