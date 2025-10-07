import 'package:flutter/material.dart';

class AppButtonStyles {
  static const Color _primaryColor = Color(0xFF0052D4);
  static const Color _onPrimaryColor = Colors.white;

  static final ButtonStyle iconButtonStyle = ButtonStyle(
    backgroundColor: WidgetStateProperty.all<Color>(_primaryColor),
    foregroundColor: WidgetStateProperty.all<Color>(_onPrimaryColor),
    iconSize: WidgetStateProperty.all<double>(32),
    shape: WidgetStateProperty.all<OutlinedBorder>(
      const CircleBorder(),
    ),
    padding: WidgetStateProperty.all<EdgeInsets>(const EdgeInsets.all(16)),
  );

  static const FloatingActionButtonThemeData floatingActionButtonTheme =
      FloatingActionButtonThemeData(
    backgroundColor: _primaryColor,
    foregroundColor: _onPrimaryColor,
    elevation: 4,
    shape: CircleBorder(),
    iconSize: 32,
  );
}
