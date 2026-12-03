import 'package:flutter/material.dart';

import 'app_sizes.dart';

/// App theme — Lato + Poppins ala ZC-POS.
class AppTheme {
  AppTheme({Brightness brightness = Brightness.light});

  ThemeData _init(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: isDark ? Colors.black12 : const Color(0xFFF4F6F8),
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF0E7C66),
        brightness: brightness,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF0E7C66),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: AppSizes.headingText,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: isDark ? Colors.white12 : const Color(0xFFFFFFFF),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.cardRadius),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? Colors.white12 : const Color(0xFFF0F4F2),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSizes.padding,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radius),
          borderSide: const BorderSide(color: Color(0xFF0E7C66), width: 1.5),
        ),
        labelStyle: const TextStyle(
          color: Colors.black54,
          fontWeight: FontWeight.w600,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Color(0xFF0E7C66),
        foregroundColor: Colors.white,
        elevation: 2,
      ),
    );

    return base.copyWith(
      scaffoldBackgroundColor: isDark ? Colors.black12 : const Color(0xFFF4F6F8),
    );
  }

  ThemeData init() => _init(Brightness.light);

  ThemeData initDark() => _init(Brightness.dark);
}
