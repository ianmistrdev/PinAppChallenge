import 'package:flutter/material.dart';

class ThemeDataConfig {
  static ThemeData themeData = ThemeData(
    fontFamily: 'ElmsSans',
    useMaterial3: true,
    colorScheme: ColorScheme(
      primary: Colors.deepOrange,
      brightness: Brightness.light,
      onPrimary: Colors.deepOrange,
      secondary: const Color(0xF8FF5722),
      onSecondary: const Color(0xF8FF5722),
      error: Colors.red,
      onError: Colors.red,
      surface: Colors.deepOrange,
      onSurface: Colors.deepOrange,
    ),
    appBarTheme: const AppBarTheme(
      iconTheme: IconThemeData(color: Colors.white),
    ),
  );
}
