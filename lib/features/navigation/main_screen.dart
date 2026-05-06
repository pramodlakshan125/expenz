import 'package:expenz/core/constants/app_colors.dart';
import 'package:expenz/features/analytics/presentation/analytics_screen.dart';
import 'package:expenz/features/home/presentation/home_screen.dart';
import 'package:expenz/features/transactions/data/dummy_transactions.dart';
import 'package:expenz/features/transactions/models/transaction_model.dart';
import 'package:expenz/features/transactions/presentation/transaction_page.dart';
import 'package:expenz/shared/widgets/custom_nav_bar.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<TransactionModel> _transactions = List<TransactionModel>.from(
    DummyTransactions.list,
  );

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        transactions: _transactions,
        onSeeAll: () => setState(() => _currentIndex = 1),
        onInsights: () => setState(() => _currentIndex = 2),
      ),
      TransactionPage(transactions: _transactions),
      AnalyticsScreen(transactions: _transactions),
      const Scaffold(body: Center(child: Text('Profile'))),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: pages),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Add transaction',
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
