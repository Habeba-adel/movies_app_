import 'package:flutter/material.dart';
import 'package:movies_app_c20/firebase_options.dart';
import 'package:movies_app_c20/core/utils/resources/app_routes.dart';
import 'package:movies_app_c20/ui/forget_password_screen.dart';
import 'package:movies_app_c20/ui/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:movies_app_c20/ui/register_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.loginRouteName,
      routes: {
        AppRoutes.loginRouteName: (context) => const LoginScreen(),
        AppRoutes.forgetPasswordRouteName: (context) => const ForgetPasswordScreen(),
        AppRoutes.registerRouteName: (context) => const RegisterScreen(),

      },
    );
  }
}