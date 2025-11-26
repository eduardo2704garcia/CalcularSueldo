import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF540863); // morado oscuro
  static const Color secondary = Color(0xFF92487A);
  static const Color accent = Color(0xFFE49BA6);
  static const Color softPink = Color(0xFFFFD3D5);
  static const Color strongPink = Color(0xFFEE6983);
}

class AppTheme {
  static ThemeData light = ThemeData(
    scaffoldBackgroundColor: AppColors.softPink,
    primaryColor: AppColors.primary,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      elevation: 4,
    ),
  );
}
