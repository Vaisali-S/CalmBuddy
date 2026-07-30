import 'package:flutter/material.dart';

class AppColors {
  final Color bg, surface, textPrimary, textMuted, accentStart, accentEnd, error;
  const AppColors({
    required this.bg, required this.surface, required this.textPrimary,
    required this.textMuted, required this.accentStart, required this.accentEnd,
    required this.error,
  });

  static const aurora = AppColors(
    bg: Color(0xFFFBF9F6),
    surface: Color(0xFFFFFFFF),
    textPrimary: Color(0xFF2D2A3D),
    textMuted: Color(0xFF8B889C),
    accentStart: Color(0xFF6C63FF),
    accentEnd: Color(0xFF4FACFE),
    error: Color(0xFFE0637A),
  );

  static const midnight = AppColors(
    bg: Color(0xFF12121A),
    surface: Color(0xFF1C1C28),
    textPrimary: Color(0xFFEDEDF5),
    textMuted: Color(0xFF9A97AC),
    accentStart: Color(0xFF8A7FFF),
    accentEnd: Color(0xFF5CC9F5),
    error: Color(0xFFFF8AA0),
  );
}

extension AppColorsExt on ThemeData {
  AppColors get calmColors =>
      brightness == Brightness.dark ? AppColors.midnight : AppColors.aurora;
}

class CalmBuddyTheme {
  static ThemeData _build(AppColors c, Brightness b) {
    return ThemeData(
      useMaterial3: true,
      brightness: b,
      scaffoldBackgroundColor: c.bg,
      colorScheme: ColorScheme.fromSeed(
        seedColor: c.accentStart,
        brightness: b,
        surface: c.surface,
        error: c.error,
      ),
      fontFamily: 'Inter',
      textTheme: TextTheme(
        headlineMedium: TextStyle(fontFamily: 'Sora', fontWeight: FontWeight.w700, color: c.textPrimary),
        headlineSmall: TextStyle(fontFamily: 'Sora', fontWeight: FontWeight.w600, color: c.textPrimary),
        bodyLarge: TextStyle(color: c.textPrimary),
        bodyMedium: TextStyle(color: c.textMuted),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: c.accentStart,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: c.textMuted.withValues(alpha: 0.15)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: c.textMuted.withValues(alpha: 0.15)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: c.accentStart, width: 1.5),
        ),
      ),
    );
  }

  static ThemeData get light => _build(AppColors.aurora, Brightness.light);
  static ThemeData get dark => _build(AppColors.midnight, Brightness.dark);
}

class AppGradients {
  static LinearGradient accent(AppColors c) => LinearGradient(
        colors: [c.accentStart, c.accentEnd],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
}
