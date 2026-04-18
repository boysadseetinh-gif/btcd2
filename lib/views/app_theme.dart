import 'package:flutter/material.dart';

/// Giao diện giản lược, nền sáng, accent teal/cyan công nghệ.
abstract class AppTheme {
  static ThemeData light() {
    const seed = Color(0xFF0D9488);
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: 'Roboto',
      colorScheme: ColorScheme.fromSeed(
        seedColor: seed,
        brightness: Brightness.light,
        surface: Colors.white,
      ),
    );
    return base.copyWith(
      scaffoldBackgroundColor: const Color(0xFFF1F5F9),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: base.colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
          color: base.colorScheme.onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: base.colorScheme.outlineVariant),
        ),
      ),
      dividerTheme: DividerThemeData(color: base.colorScheme.outlineVariant),
      listTileTheme: ListTileThemeData(
        iconColor: seed,
        textColor: base.colorScheme.onSurface,
      ),
    );
  }
}
