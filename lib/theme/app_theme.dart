import 'package:flutter/material.dart';

/// Strict 2-color (Black & White) minimalist Material 3 theme.
class AppTheme {
  static const Color pureBlack = Color(0xFF000000);
  static const Color pureWhite = Color(0xFFFFFFFF);

  static ThemeData get light => _buildTheme(Brightness.light);
  static ThemeData get dark => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final fg = isDark ? pureWhite : pureBlack;
    final bg = isDark ? pureBlack : pureWhite;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: fg,
      onPrimary: bg,
      primaryContainer: fg.withValues(alpha: 0.08),
      onPrimaryContainer: fg,
      secondary: fg,
      onSecondary: bg,
      secondaryContainer: fg.withValues(alpha: 0.06),
      onSecondaryContainer: fg,
      tertiary: fg,
      onTertiary: bg,
      error: fg,
      onError: bg,
      surface: bg,
      onSurface: fg,
      onSurfaceVariant: fg.withValues(alpha: 0.62),
      outline: fg.withValues(alpha: 0.25),
      outlineVariant: fg.withValues(alpha: 0.14),
      surfaceContainerLowest: bg,
      surfaceContainerLow: fg.withValues(alpha: 0.03),
      surfaceContainer: fg.withValues(alpha: 0.05),
      surfaceContainerHigh: fg.withValues(alpha: 0.08),
      surfaceContainerHighest: fg.withValues(alpha: 0.12),
    );

    final base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: brightness,
      scaffoldBackgroundColor: bg,
      dividerColor: colorScheme.outlineVariant,
      visualDensity: VisualDensity.standard,
    );

    return base.copyWith(
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: bg,
        foregroundColor: fg,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: fg,
          foregroundColor: bg,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13.5,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: fg,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          side: BorderSide(color: colorScheme.outline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13.5,
          ),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: fg,
        contentTextStyle: TextStyle(color: bg, fontWeight: FontWeight.w500),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
