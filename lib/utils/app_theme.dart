import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Light Theme Colors (Sky Blue Nuance)
  static const Color lightBackground = Color(0xFFE3F2FD); // Light Blue 50
  static const Color lightSurface = Colors.white;
  static const Color lightPrimary = Color(0xFF0288D1); // Light Blue 700
  static const Color lightSecondary = Color(0xFF29B6F6); // Light Blue 400
  static const Color lightTextPrimary = Color(0xFF01579B); // Light Blue 900
  static const Color lightTextSecondary = Color(0xFF0277BD); // Light Blue 800

  // Dark Theme Colors (Dark Blue Nuance)
  static const Color darkBackground = Color(0xFF0D1B2A); // Very Dark Blue
  static const Color darkSurface = Color(0xFF1B263B); // Dark Blue Surface
  static const Color darkPrimary = Color(
    0xFF4FC3F7,
  ); // Light Blue 300 (High contrast for dark mode)
  static const Color darkSecondary = Color(0xFF81D4FA); // Light Blue 200
  static const Color darkTextPrimary = Colors.white;
  static const Color darkTextSecondary = Colors.white70;

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: lightBackground,
      primaryColor: lightPrimary,
      colorScheme: const ColorScheme.light(
        primary: lightPrimary,
        secondary: lightSecondary,
        surface: lightSurface,
        onPrimary: Colors.white,
        onSurface: lightTextPrimary,
      ),
      useMaterial3: true,
      textTheme: GoogleFonts.outfitTextTheme(
        ThemeData.light().textTheme,
      ).apply(bodyColor: lightTextPrimary, displayColor: lightTextPrimary),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: lightTextPrimary),
      ),
      iconTheme: const IconThemeData(color: lightPrimary),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,
      primaryColor: darkPrimary,
      colorScheme: const ColorScheme.dark(
        primary: darkPrimary,
        secondary: darkSecondary,
        surface: darkSurface,
        onPrimary: Colors.white,
        onSurface: darkTextPrimary,
      ),
      useMaterial3: true,
      textTheme: GoogleFonts.outfitTextTheme(
        ThemeData.dark().textTheme,
      ).apply(bodyColor: darkTextPrimary, displayColor: darkTextPrimary),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: darkTextPrimary),
      ),
      iconTheme: const IconThemeData(color: darkPrimary),
    );
  }
}
