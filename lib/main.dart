import 'package:flutter/material.dart';
import 'package:movies_app_c20/ui/home/home_layout.dart';

import 'package:shared_preferences/shared_preferences.dart';
// استوردي هنا شاشة Home أو Login اللي هتروحي عليها بعد الـ Onboarding

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final bool isOnboardingSeen = prefs.getBool('isOnboardingSeen') ?? false;

  runApp(MyApp(isOnboardingSeen: isOnboardingSeen));
}

class MyApp extends StatelessWidget {
  final bool isOnboardingSeen;

  const MyApp({super.key, required this.isOnboardingSeen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     home:HomeLayout() ,
    );
  }
}

