import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/instructions_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/daily_challenge_screen.dart';

final ValueNotifier<ThemeMode> appThemeMode = ValueNotifier(ThemeMode.light);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const UnloxApp());
}

class UnloxApp extends StatelessWidget {
  const UnloxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: appThemeMode,
      builder: (context, mode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'UNLOX Smart Quiz',
          themeMode: mode,

          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF5425A8),
            ),
            scaffoldBackgroundColor: const Color(0xFFF7F5FF),
            useMaterial3: true,
          ),

          darkTheme: ThemeData(
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF9B7AE8),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),

          initialRoute: '/',

          onGenerateRoute: (settings) {
            switch (settings.name) {
              case '/':
                return MaterialPageRoute(
                  builder: (context) => const AuthGate(),
                );

              case '/signup':
                return MaterialPageRoute(
                  builder: (context) => const SignupScreen(),
                );

              case '/instructions':
                final category = settings.arguments as String? ?? 'Technology';

                return MaterialPageRoute(
                  builder: (context) => InstructionsScreen(category: category),
                );

              case '/quiz':
                final category = settings.arguments as String? ?? 'Technology';

                return MaterialPageRoute(
                  builder: (context) => QuizScreen(category: category),
                );

              case '/result':
                final result = settings.arguments == null
                    ? <String, dynamic>{}
                    : Map<String, dynamic>.from(settings.arguments as Map);

                return MaterialPageRoute(
                  builder: (context) => ResultScreen(result: result),
                );

              case '/profile':
                return MaterialPageRoute(
                  builder: (context) => const ProfileScreen(),
                );

              case '/leaderboard':
                return MaterialPageRoute(
                  builder: (context) => const LeaderboardScreen(),
                );

              case '/daily':
                return MaterialPageRoute(
                  builder: (context) => const DailyChallengeScreen(),
                );

              default:
                return null;
            }
          },
        );
      },
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          return HomeScreen(
            isDarkMode: appThemeMode.value == ThemeMode.dark,
            onToggleTheme: () {
              appThemeMode.value = appThemeMode.value == ThemeMode.dark
                  ? ThemeMode.light
                  : ThemeMode.dark;
            },
          );
        }

        return const LoginScreen();
      },
    );
  }
}
