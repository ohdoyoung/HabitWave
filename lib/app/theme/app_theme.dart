import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF3F51B5); // Indigo
  static const Color backgroundColor = Color(0xFFF7F8FA); // 연한 배경색
  static const Color textSecondaryColor = Color(0xFF6B7280); // 회색톤

  static ThemeData get light {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
      useMaterial3: true,
      scaffoldBackgroundColor: backgroundColor,
    );
  }
}
