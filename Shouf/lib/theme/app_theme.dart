import 'package:flutter/material.dart';

class AppTheme {
  static const Color forestGreen = Color(0xFF2E8B57); // Sea Green
  static const Color turquoise = Color(0xFF00CED1);   // Turquoise

  static const Gradient mysticForestGradient = LinearGradient(
    colors: [forestGreen, turquoise],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ✅ Light Theme
  static ThemeData lightTheme = ThemeData(
    fontFamily: "Inter",
    brightness: Brightness.light,
    primaryColor: forestGreen,
    scaffoldBackgroundColor: Colors.grey[100],

    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: forestGreen,
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: "Inter",
      ),
    ),

    // ✅ Icon Styling
    iconTheme: const IconThemeData(
      color: forestGreen,
      size: 24,
    ),

    // Text styles
    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: forestGreen),
      headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: forestGreen),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.black54),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: forestGreen,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: forestGreen,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    ),

    // Input fields
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: forestGreen, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      labelStyle: const TextStyle(color: forestGreen),
    ),

    // Snackbar
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: forestGreen,
      contentTextStyle: TextStyle(color: Colors.white),
    ),
  );

  // ✅ Dark Theme
  static ThemeData darkTheme = ThemeData(
    fontFamily: "Inter",
    brightness: Brightness.dark,
    primaryColor: turquoise,
    scaffoldBackgroundColor: const Color(0xFF121212),

    appBarTheme: const AppBarTheme(
      backgroundColor: turquoise,
      foregroundColor: Colors.black,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: "Inter",
      ),
    ),

    // ✅ Icon Styling
    iconTheme: const IconThemeData(
      color: turquoise,
      size: 24,
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: turquoise),
      headlineMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: turquoise),
      bodyLarge: TextStyle(fontSize: 16, color: Colors.white70),
      bodyMedium: TextStyle(fontSize: 14, color: Colors.white60),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: turquoise,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: turquoise,
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1E1E1E),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: turquoise, width: 2),
          borderRadius: BorderRadius.circular(12)),
      labelStyle: const TextStyle(color: turquoise),
    ),

    snackBarTheme: const SnackBarThemeData(
      backgroundColor: turquoise,
      contentTextStyle: TextStyle(color: Colors.black),
    ),
  );
}
