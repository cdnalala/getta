import 'package:flutter/material.dart';

class AppTheme {
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1E1E1E);
  static const Color green = Color(0xFF34C759);
  static const Color orange = Color(0xFFFF9500);
  static const Color red = Color(0xFFFF3B30);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8E8E93);

  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        primaryColor: green,
        backgroundColor: background,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          primary: green,
          secondary: orange,
          error: red,
          background: background,
          surface: surface,
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: 'PingFang SC', fontWeight: FontWeight.bold),
          displayMedium: TextStyle(fontFamily: 'PingFang SC', fontWeight: FontWeight.bold),
          displaySmall: TextStyle(fontFamily: 'PingFang SC', fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(fontFamily: 'PingFang SC', fontWeight: FontWeight.bold),
          headlineSmall: TextStyle(fontFamily: 'PingFang SC', fontWeight: FontWeight.bold),
          titleLarge: TextStyle(fontFamily: 'PingFang SC'),
          titleMedium: TextStyle(fontFamily: 'PingFang SC'),
          titleSmall: TextStyle(fontFamily: 'PingFang SC'),
          bodyLarge: TextStyle(fontFamily: 'PingFang SC'),
          bodyMedium: TextStyle(fontFamily: 'PingFang SC'),
          bodySmall: TextStyle(fontFamily: 'PingFang SC'),
        ),
        iconTheme: const IconThemeData(color: textPrimary),
      );
}
