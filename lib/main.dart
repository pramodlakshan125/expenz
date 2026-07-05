import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expenz/core/constants/app_colors.dart';
import 'package:expenz/core/theme/appearance_settings.dart';
import 'package:expenz/features/auth/presentation/login_screen.dart';
import 'package:expenz/features/navigation/main_screen.dart';
import 'package:expenz/features/onboarding/presentation/first_launch_gate.dart';
import 'package:expenz/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
    cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
  );
  await AppearanceSettings.load();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: AppearanceSettings.mode,
      builder: (context, mode, child) => MaterialApp(
        themeMode: mode,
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
        darkTheme: ThemeData(
          brightness: Brightness.dark,
          fontFamily: 'Inter',
          colorScheme: const ColorScheme.dark(
            primary: AppColors.darkAccent,
            onPrimary: AppColors.darkBackground,
            surface: AppColors.darkCardSurface,
            onSurface: AppColors.darkText,
            onSurfaceVariant: AppColors.darkTextSecondary,
          ),
          scaffoldBackgroundColor: AppColors.darkBackground,
        ),
        home: FirstLaunchGate(
          builder: (context) => StreamBuilder<User?>(
            stream: FirebaseAuth.instance.userChanges(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }
              return snapshot.hasData ? const MainScreen() : const LogIn();
            },
          ),
        ),
      ),
    );
  }
}
