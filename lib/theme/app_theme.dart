import 'package:flutter/material.dart';

class AppTheme {
  static const Color backgroundColor = Color(0xFF121212);
  static const Color surfaceColor = Color(0xFF1E1E1E);
  static const Color successAccent = Color(0xFF00E676);
  static const Color errorAccent = Color(0xFFFF5252);
  static const Color accentColor = Color(0xFF00B0FF); // Light blue accent

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: backgroundColor,
      canvasColor: backgroundColor,
      cardColor: surfaceColor,
      colorScheme: const ColorScheme.dark(
        primary: successAccent,
        secondary: accentColor,
        error: errorAccent,
        surface: surfaceColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceColor,
        elevation: 0,
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: Colors.white70),
        titleLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      ),
    );
  }

  static const TextStyle monospaceStyle = TextStyle(
    fontFamily: 'monospace',
    fontFamilyFallback: ['Courier', 'Consolas'],
    fontSize: 14,
    height: 1.5,
    color: Colors.white,
  );
}
