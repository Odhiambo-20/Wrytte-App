import 'package:flutter/material.dart';

class AppTheme {
  static const bgTop = Color(0xFF0B0F14);
  static const bgBottom = Color(0xFF080B10);

  static const surface = Color(0xFF222833);
  static const surface2 = Color(0xFF1C222C);

  static const textPrimary = Color(0xFFF2F4F7);
  static const textSecondary = Color(0xFFA9B1BC);

  static const accent = Color(0xFF4AA3FF);

  static ThemeData dark() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: Colors.transparent,
      colorScheme: base.colorScheme.copyWith(
        primary: accent,
        surface: surface,
      ),
      textTheme: base.textTheme.apply(
        fontFamily: 'Roboto',
        bodyColor: textPrimary,
        displayColor: textPrimary,
      ),
    );
  }
}

