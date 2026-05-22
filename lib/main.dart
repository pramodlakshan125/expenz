import 'package:expenz/core/constants/app_colors.dart';
import 'package:expenz/features/navigation/main_screen.dart';
import 'package:expenz/features/onboarding/presentation/first_launch_gate.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expenz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter',
        colorScheme: const ColorScheme.light(
          primary: AppColors.primary,
          onPrimary: AppColors.textOnPrimary,
          secondary: AppColors.safeState,
          error: AppColors.dangerState,
          surface: AppColors.cardSurface,
          onSurface: AppColors.textPrimary,
          onSurfaceVariant: AppColors.textSecondary,
        ),
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: FirstLaunchGate(builder: (context) => const MainScreen()),
    );
  }
}
