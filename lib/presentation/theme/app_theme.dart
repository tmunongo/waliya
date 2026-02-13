import 'package:flutter/material.dart';

class AppTheme {
  // Base Colors
  static const background = Color(0xFF0A0A0A);
  static const surface = Color(0xFF1A1A1A);
  static const primary = Color(0xFFFFFFFF);
  static const secondary = Color(0xFF888888);
  static const accent = Color(0xFF00FFB3);
  static const error = Color(0xFFFF4444);
  static const success = Color(0xFF00FF88);

  // Ethiopia Flag Colors
  static const ethiopianGreen = Color(0xFF009639);
  static const ethiopianYellow = Color(0xFFFFDE00);
  static const ethiopianRed = Color(0xFFDA121A);

  // Typography
  static const displayFont = 'SF Pro Display';
  static const monoFont = 'SF Mono';

  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: background,
      primaryColor: primary,
      colorScheme: const ColorScheme.dark(
        primary: primary,
        secondary: secondary,
        surface: surface,
        error: error,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 64,
          fontWeight: FontWeight.w700,
          color: primary,
          letterSpacing: -2,
        ),
        displayMedium: TextStyle(
          fontSize: 48,
          fontWeight: FontWeight.w600,
          color: primary,
          letterSpacing: -1.5,
        ),
        displaySmall: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.w600,
          color: primary,
          letterSpacing: -1,
        ),
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w500,
          color: primary,
        ),
        bodyLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          color: primary,
          height: 1.6,
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: secondary,
          height: 1.5,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: primary,
          letterSpacing: 0.5,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: background,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: ethiopianGreen,
        unselectedItemColor: secondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }

  // Animations
  static const Duration quickTransition = Duration(milliseconds: 150);
  static const Duration normalTransition = Duration(milliseconds: 300);
  static const Duration slowTransition = Duration(milliseconds: 600);

  static const Curve defaultCurve = Curves.easeInOutCubic;

  // Ethiopia gradient (for backgrounds/accents)
  static const LinearGradient ethiopiaGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [ethiopianGreen, ethiopianYellow, ethiopianRed],
    stops: [0.0, 0.5, 1.0],
  );
}
