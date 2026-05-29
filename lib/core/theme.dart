import 'package:flutter/material.dart';

ThemeData get chokhDarkTheme {
  return ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF00C896),
    scaffoldBackgroundColor: const Color(0xFF0A0A0A),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF00C896),
      surface: Color(0xFF1A1A1A),
    ),
  );
}
