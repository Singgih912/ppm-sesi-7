import 'package:flutter/material.dart';

class AppColors {
  static const seed = Color(0xFF5B5BD6);
  static const background = Color(0xFFF5F6FB);
  static const ink = Color(0xFF1B1C2E);
  static const muted = Color(0xFF6B6F85);
  static const gradientStart = Color(0xFF4F46E5);
  static const gradientEnd = Color(0xFF9333EA);

  /// Warna aksen untuk kartu mata kuliah.
  static const palette = [
    Color(0xFF4F46E5),
    Color(0xFF0EA5E9),
    Color(0xFF10B981),
    Color(0xFFF59E0B),
    Color(0xFFEC4899),
    Color(0xFF8B5CF6),
  ];
}

ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: AppColors.seed);
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: AppColors.ink,
        fontSize: 26,
        fontWeight: FontWeight.w800,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      indicatorColor: AppColors.seed.withAlpha(40),
      height: 68,
    ),
  );
}
