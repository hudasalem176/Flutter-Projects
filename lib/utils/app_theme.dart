import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData buildTheme() {
    final Color primaryPurple = const Color(0xFF6D28D9);
    final Color accentIndigo = const Color(0xFF4F46E5);
    final Color darkBackground = const Color(0xFF0F172A);
    final Color darkSurface = const Color(0xFF1E293B);

    return ThemeData(
      fontFamily: 'Inter',
      colorScheme: ColorScheme.dark(
        primary: primaryPurple,
        secondary: accentIndigo,
        surface: darkSurface,
        background: darkBackground,
        onPrimary: Colors.white,
        onSurface: Colors.white,
        onBackground: Colors.white,
      ),
      scaffoldBackgroundColor: darkBackground,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white70),
        headlineLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: darkSurface.withOpacity(0.9),
        dialBackgroundColor: darkSurface.withOpacity(0.8),
        hourMinuteTextColor: Colors.white,
        entryModeIconColor: primaryPurple,
      ),
      useMaterial3: true,
    );
  }
}