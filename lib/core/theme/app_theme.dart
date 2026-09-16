import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';

abstract final class AppTheme {
  static ThemeData get light => _base(
    Brightness.light,
    const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      surface: AppColors.surface,
      error: AppColors.error,
      onPrimary: AppColors.textOnPrimary,
      onSurface: AppColors.textPrimary,
    ),
    scaffoldBackground: AppColors.background,
    bodyColor: AppColors.textPrimary,
    subtleColor: AppColors.textSecondary,
  );

  static ThemeData get dark => _base(
    Brightness.dark,
    const ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.accent,
      surface: AppColors.surfaceDark,
      error: AppColors.error,
      onPrimary: AppColors.textOnPrimary,
      onSurface: AppColors.textPrimaryDark,
    ),
    scaffoldBackground: AppColors.backgroundDark,
    bodyColor: AppColors.textPrimaryDark,
    subtleColor: AppColors.textSecondaryDark,
  );

  static ThemeData _base(
    Brightness brightness,
    ColorScheme colorScheme, {
    required Color scaffoldBackground,
    required Color bodyColor,
    required Color subtleColor,
  }) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      fontFamily: AppTextStyles.fontFamily,
      textTheme: _textTheme(bodyColor, subtleColor),
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBackground,
        foregroundColor: bodyColor,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextStyles.headlineSmall.copyWith(color: bodyColor),
      ),
      cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          disabledBackgroundColor: AppColors.disabled,
          minimumSize: const Size.fromHeight(52),
          elevation: 0,
          textStyle: AppTextStyles.button,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colorScheme.primary,
          minimumSize: const Size.fromHeight(52),
          textStyle: AppTextStyles.button,
          side: BorderSide(color: colorScheme.primary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),
    );
  }

  static TextTheme _textTheme(Color bodyColor, Color subtleColor) {
    return TextTheme(
      displayLarge: AppTextStyles.displayLarge.copyWith(color: bodyColor),
      headlineLarge: AppTextStyles.headlineLarge.copyWith(color: bodyColor),
      headlineSmall: AppTextStyles.headlineSmall.copyWith(color: bodyColor),
      titleMedium: AppTextStyles.titleMedium.copyWith(color: bodyColor),
      bodyLarge: AppTextStyles.bodyLarge.copyWith(color: bodyColor),
      bodyMedium: AppTextStyles.bodyMedium.copyWith(color: bodyColor),
      bodySmall: AppTextStyles.caption.copyWith(color: subtleColor),
      labelLarge: AppTextStyles.button.copyWith(color: bodyColor),
    );
  }
}
