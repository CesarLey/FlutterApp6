import 'package:counterapp/core/themes/app_button_styles.dart';
import 'package:counterapp/core/themes/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static const Color _primaryColor = Color(0xFF0052D4);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: _primaryColor,
        primary: _primaryColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: _primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      scaffoldBackgroundColor: Colors.white,
      textTheme: const TextTheme(
        displayLarge: AppTextStyles.counterNumber,
        bodyLarge: AppTextStyles.counterLabel,
      ),
      iconButtonTheme: IconButtonThemeData(
        style: AppButtonStyles.iconButtonStyle,
      ),
      floatingActionButtonTheme: AppButtonStyles.floatingActionButtonTheme,
    );
  }
}