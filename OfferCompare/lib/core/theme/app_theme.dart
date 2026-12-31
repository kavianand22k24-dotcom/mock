import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// The premium navy & white theme used across the OfferCompare app.
abstract final class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: AppColors.navy800,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.navy800,
      onPrimary: AppColors.white,
      primaryContainer: AppColors.navy100,
      onPrimaryContainer: AppColors.navy900,
      secondary: AppColors.navy600,
      onSecondary: AppColors.white,
      secondaryContainer: AppColors.navy50,
      onSecondaryContainer: AppColors.navy900,
      tertiary: AppColors.navy500,
      onTertiary: AppColors.white,
      surface: AppColors.white,
      onSurface: AppColors.ink,
      error: AppColors.danger,
      onError: AppColors.white,
      outline: AppColors.line,
      outlineVariant: AppColors.line,
    );

    // Start from the full default type scale, then refine the styles we use.
    final TextTheme textTheme = ThemeData().textTheme.copyWith(
          displayLarge: const TextStyle(
            fontSize: 56,
            fontWeight: FontWeight.w800,
            color: AppColors.navy900,
            letterSpacing: -1.5,
            height: 1.05,
          ),
          headlineMedium: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: AppColors.navy900,
            letterSpacing: -0.6,
            height: 1.2,
          ),
          titleLarge: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: AppColors.navy900,
            letterSpacing: -0.3,
          ),
          titleMedium: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.ink,
            letterSpacing: -0.1,
          ),
          titleSmall: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.navy900,
          ),
          bodyLarge: const TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w400,
            color: AppColors.textSecondary,
            height: 1.55,
          ),
          bodyMedium: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.textSecondary,
            height: 1.5,
          ),
          bodySmall: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w400,
            color: AppColors.textTertiary,
            height: 1.45,
          ),
          labelLarge: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
          labelMedium: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
          labelSmall: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.3,
            color: AppColors.textTertiary,
          ),
        );

    final RoundedRectangleBorder buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(14),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: AppColors.white,
      canvasColor: AppColors.white,
      iconTheme: const IconThemeData(color: AppColors.navy800, size: 24),

      // ── App bar: clean white bar, navy wordmark, hairline divider ────────
      appBarTheme: AppBarThemeData(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.navy900,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleSpacing: 20,
        titleTextStyle: textTheme.titleLarge,
        iconTheme: const IconThemeData(color: AppColors.navy900, size: 24),
        shape: const Border(
          bottom: BorderSide(color: AppColors.line, width: 1),
        ),
      ),

      // ── Cards ────────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: AppColors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.line),
        ),
      ),

      // ── Buttons: solid navy pills ────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.navy800,
          foregroundColor: AppColors.white,
          elevation: 0,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: buttonShape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.navy800,
          foregroundColor: AppColors.white,
          elevation: 0,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: buttonShape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.navy800,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          side: const BorderSide(color: AppColors.navy200, width: 1.5),
          shape: buttonShape,
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.navy700,
          textStyle: textTheme.labelLarge,
          shape: buttonShape,
        ),
      ),

      // ── FAB: navy rounded square ────────────────────────────────────────
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.navy800,
        foregroundColor: AppColors.white,
        elevation: 3,
        focusElevation: 4,
        hoverElevation: 5,
        highlightElevation: 6,
        iconSize: 26,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
      ),

      // ── Inputs: soft navy-tint fill with navy focus ring ────────────────
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: AppColors.navy50,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        hintStyle: textTheme.bodyMedium,
        labelStyle: textTheme.bodyMedium,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.navy700, width: 2),
        ),
      ),

      // ── Dividers ─────────────────────────────────────────────────────────
      dividerTheme: const DividerThemeData(
        color: AppColors.line,
        thickness: 1,
        space: 1,
      ),

      // ── Bottom navigation (for upcoming tabs) ───────────────────────────
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: AppColors.white,
        indicatorColor: AppColors.navy100,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 68,
      ),
    );
  }
}
