import 'package:flutter/material.dart';

abstract class AppColors {
  Color get primaryColor;
  Color get onPrimaryColor;
  Color get secondaryColor;
  Color get onSecondaryColor;
  Color get surfaceColor;
  Color get onSurfaceColor;
  Color get errorColor;
  Color get onErrorColor;
  Color get successColor;
  Brightness get brightness;
}

class DarkAppColors implements AppColors {
  @override
  Brightness get brightness => Brightness.dark;


  @override
  Color get primaryColor => const Color(0xFFFFBB3B);

  @override
  Color get onPrimaryColor => const Color(0xFF121312);


  @override
  Color get secondaryColor => const Color(0xFF282A28);

  @override
  Color get onSecondaryColor => const Color(0xFFFFFFFF);


  @override
  Color get surfaceColor => const Color(0xFF121312);

  @override
  Color get onSurfaceColor => const Color(0xFFFFFFFF);


  @override
  Color get errorColor => const Color(0xFFE82626);

  @override
  Color get onErrorColor => const Color(0xFFFFFFFF);


  @override
  Color get successColor => const Color(0xFF57AA53);
}