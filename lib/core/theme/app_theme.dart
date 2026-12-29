import 'package:material_ui/material_ui.dart';

import 'accent_palette.dart';
import 'app_colors.dart';
import 'app_elevation.dart';
import 'app_motion.dart';
import 'app_radii.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Builds the light and dark [ThemeData] from the design tokens. Component
/// themes read only tokens, so no widget needs a literal color or size.
abstract final class AppTheme {
  static ThemeData get light => _build(
    Brightness.light,
    AppColors.light,
    AppElevation.light,
    AccentPalette.light,
  );

  static ThemeData get dark => _build(
    Brightness.dark,
    AppColors.dark,
    AppElevation.dark,
    AccentPalette.dark,
  );

  static ThemeData _build(
    Brightness brightness,
    AppColors c,
    AppElevation elevation,
    AccentPalette accents,
  ) {
    const spacing = AppSpacing.standard;
    const radii = AppRadii.standard;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: c.primary,
      onPrimary: c.onPrimary,
      // Material's secondary roles follow primary so stock components (chips,
      // segments) never borrow the streak color. Streak UI reads AppColors.
      secondary: c.primary,
      onSecondary: c.onPrimary,
      secondaryContainer: c.surfaceMuted,
      onSecondaryContainer: c.textPrimary,
      tertiary: c.success,
      onTertiary: c.onSuccess,
      error: c.danger,
      onError: c.onDanger,
      surface: c.surface,
      onSurface: c.textPrimary,
      onSurfaceVariant: c.textMuted,
      surfaceContainerLowest: c.background,
      surfaceContainer: c.surface,
      surfaceContainerHighest: c.surfaceMuted,
      outline: c.outline,
      outlineVariant: c.borderSubtle,
      shadow: elevation.shadowColor,
    );
    final textTheme = AppTypography.textTheme(c.textPrimary, c.textMuted);
    final minTarget = Size(spacing.minTouchTarget, spacing.minTouchTarget);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.background,
      fontFamily: AppTypography.body,
      textTheme: textTheme,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      extensions: [
        c,
        spacing,
        radii,
        elevation,
        AppMotion.standard,
        AppTextStyles.forColor(c.textPrimary),
        accents,
      ],
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        foregroundColor: c.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      // Kaku: the active tab is a sharp signal-yellow block with soot ink.
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.background,
        indicatorColor: c.signal,
        indicatorShape: RoundedRectangleBorder(borderRadius: radii.mdAll),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        labelTextStyle: WidgetStatePropertyAll(textTheme.labelMedium),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? c.onSignal
                : c.textMuted,
          ),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: c.textPrimary,
        foregroundColor: c.background,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(borderRadius: radii.mdAll),
        extendedTextStyle: textTheme.labelLarge,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.textPrimary,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: c.background),
        // Yellow reads on the soot bar in light mode only.
        actionTextColor: brightness == Brightness.light ? c.signal : c.onSignal,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: radii.mdAll),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: radii.mdAll),
      ),
      dividerTheme: DividerThemeData(
        color: c.borderSubtle,
        thickness: elevation.borderWidth,
        space: elevation.borderWidth,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: c.textPrimary.withValues(alpha: 0.4),
        shape: RoundedRectangleBorder(borderRadius: radii.sheet),
        showDragHandle: true,
        dragHandleColor: c.outline,
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStatePropertyAll(minTarget),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: radii.mdAll),
          ),
          textStyle: WidgetStatePropertyAll(textTheme.labelLarge),
          // Selection uses primary; streak colors are reserved for streaks.
          backgroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? c.primary
                : Colors.transparent,
          ),
          foregroundColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? c.onPrimary
                : c.textPrimary,
          ),
          side: WidgetStatePropertyAll(BorderSide(color: c.outline)),
        ),
      ),
      // Selected chips match selected segments: filled primary, so selection
      // reads stronger than the outlined unselected chips.
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: radii.mdAll),
        color: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? c.primary : c.surface,
        ),
        checkmarkColor: c.onPrimary,
        labelStyle: textTheme.labelLarge?.copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? c.onPrimary
                : c.textPrimary,
          ),
        ),
        side: WidgetStateBorderSide.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? BorderSide(color: c.primary)
              : BorderSide(color: c.outline),
        ),
      ),
      switchTheme: const SwitchThemeData(
        materialTapTargetSize: MaterialTapTargetSize.padded,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.primary,
        circularTrackColor: c.surfaceMuted,
      ),
      listTileTheme: ListTileThemeData(
        minVerticalPadding: spacing.md,
        minTileHeight: spacing.minTouchTarget,
        iconColor: c.textMuted,
        titleTextStyle: textTheme.bodyLarge,
      ),
    );
  }
}
