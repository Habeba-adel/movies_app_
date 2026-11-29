import 'package:flutter/material.dart';
import 'package:movies_app_c20/ui/home/home_layout.dart';

void main() {
  runApp(const MoviesApp());
}
class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeLayout(),
    );
  }
}