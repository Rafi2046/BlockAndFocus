import 'package:material_ui/material_ui.dart';

/// Spacing scale on a 4dp grid, plus the minimum touch target.
@immutable
final class AppSpacing extends ThemeExtension<AppSpacing> {
  const AppSpacing();

  static const AppSpacing standard = AppSpacing();

  final double xs = 4;
  final double sm = 8;
  final double md = 12;
  final double lg = 16;
  final double xl = 24;
  final double xxl = 32;
  final double xxxl = 48;

  /// Minimum width and height of anything tappable.
  final double minTouchTarget = 48;

  /// Horizontal padding for full screens.
  double get screen => lg;

  @override
  AppSpacing copyWith() => this;

  @override
  AppSpacing lerp(AppSpacing? other, double t) => this;
}
