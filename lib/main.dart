import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:movies_app_c20/core/utils/resources/app_routes.dart';
import 'package:movies_app_c20/firebase_options.dart';
import 'package:movies_app_c20/ui/forget_password_screen.dart';
import 'package:movies_app_c20/ui/home/home_layout.dart';
import 'package:movies_app_c20/ui/login_screen.dart';
import 'package:movies_app_c20/ui/onboarding/onboarding_screen.dart';
import 'package:movies_app_c20/ui/register_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final prefs = await SharedPreferences.getInstance();
  final bool isCompleted = prefs.getBool('isOnboardingSeen') ?? false;

  runApp(MyApp(isCompleted: isCompleted));
}

class MyApp extends StatelessWidget {
  final bool isCompleted;

  const MyApp({super.key, required this.isCompleted});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        AppRoutes.onBoardingRouteName: (context) => const OnboardingScreen(),
        AppRoutes.loginRouteName: (context) => const LoginScreen(),
        AppRoutes.registerRouteName: (context) => const RegisterScreen(),
        AppRoutes.forgetPasswordRouteName: (context) =>
        const ForgetPasswordScreen(),
        AppRoutes.homeRouteName: (context) => const HomeLayout(),
      },
      initialRoute: isCompleted
          ? AppRoutes.loginRouteName
          : AppRoutes.onBoardingRouteName,
    );
  }
}