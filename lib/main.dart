import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:expenz/core/theme/app_theme.dart';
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
        scrollBehavior: const AppScrollBehavior(),
        themeMode: mode,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        title: 'Expenz',
        debugShowCheckedModeBanner: false,
        home: FirstLaunchGate(
          builder: (context) => StreamBuilder<User?>(
            stream: FirebaseAuth.instance.userChanges(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }
              if (snapshot.hasData) {
                return const MainScreen();
              }
              return const LogIn();
            },
          ),
        ),
      ),
    );
  }
}
