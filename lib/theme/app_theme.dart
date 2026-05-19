import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTheme {
  // Bootstrap style
  static const primary = Color.fromRGBO(98, 19, 51, 1);
  static const secondary = Color.fromRGBO(152, 152, 154, 1);

  static const success = Color.fromRGBO(30, 91, 79, 1);
  static const danger = Color.fromRGBO(156, 35, 72, 1);
  static const warning = Color.fromRGBO(166, 128, 45, 1);
  static const info = Color.fromRGBO(231, 210, 149, 1);
  static const blue = Colors.blue;
  static const cyan = Colors.cyan;
  static const teal = Colors.teal;
  static const lime = Colors.lime;
  static const indigo = Colors.indigo;

  static const light = Color(0xFFF8F9FA);
  static const dark = Color(0xFF212529);

  static const background = Color(0xFFFFFFFF);
  static const background_5 = Color.fromARGB(135, 255, 255, 255);
  static const surface = Color(0xFFF5F5F5);

  static const textPrimary = Color(0xFF212529);
  static const textSecondary = Color(0xFF6C757D);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: false,

    colorScheme: ColorScheme(
      brightness: Brightness.light,

      primary: primary,
      onPrimary: Colors.white,

      secondary: secondary,
      onSecondary: Colors.white,

      error: danger,
      onError: Colors.white,

      surface: surface,
      onSurface: textPrimary,
    ),

    scaffoldBackgroundColor: background,

    appBarTheme: const AppBarTheme(
      backgroundColor: primary,
      foregroundColor: Colors.white,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: primary,
        statusBarIconBrightness: Brightness.light, // Android
        statusBarBrightness: Brightness.light, // iOS
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}
