import 'package:flutter/material.dart';

class AppButtonStyles {
  static final ButtonStyle iconButtonStyle = IconButton.styleFrom(
    foregroundColor: Colors.white,
    backgroundColor: const Color(0xFF0052D4),
    shape: const CircleBorder(),
    padding: const EdgeInsets.all(16),
    elevation: 4.0,
  );

  static const FloatingActionButtonThemeData floatingActionButtonTheme =
      FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF0052D4),
    foregroundColor: Colors.white,
    elevation: 4.0,
    shape: CircleBorder(),
  );
}