import 'package:flutter/material.dart';

class AppButtonStyles {
  static final ButtonStyle iconButton = IconButton.styleFrom(
    foregroundColor: Colors.white,
    backgroundColor: Colors.transparent,
    shape: const CircleBorder(),
  );

  static final ButtonStyle floatingActionButton = FloatingActionButton.styleFrom(
    shape: const StadiumBorder(),
    backgroundColor: AppTheme.primaryColor,
  );
}

class AppTheme {
  static const Color primaryColor = Color(0xFF6200EE);
}
