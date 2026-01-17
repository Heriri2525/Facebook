import 'package:flutter/material.dart';

class FacebookTheme {
  static const Color fbBlue = Color(0xFF1877F2);
  static const Color fbGrey = Color(0xFFF0F2F5);
  static const Color fbBlack = Color(0xFF050505);
  static const Color fbDarkGrey = Color(0xFF65676B);

  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: fbBlue,
      scaffoldBackgroundColor: fbGrey,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: fbBlack),
        titleTextStyle: TextStyle(
          color: fbBlue,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: fbBlue,
        primary: fbBlue,
        secondary: fbBlue,
      ),
      useMaterial3: true,
    );
  }
}
