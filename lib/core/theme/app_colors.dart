import 'package:material_ui/material_ui.dart';

/// Palette A, "Terracotta & Honey". Contrast ratios (WCAG 2.1) are noted
/// against `surface` unless stated; every text pair meets AA (4.5:1).
@immutable
final class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.borderSubtle,
    required this.outline,
    required this.textPrimary,
    required this.textMuted,
    required this.primary,
    required this.onPrimary,
    required this.streak,
    required this.onStreak,
    required this.streakInk,
    required this.success,
    required this.onSuccess,
    required this.danger,
    required this.onDanger,
    required this.dangerInk,
  });

  static const AppColors light = AppColors(
    background: Color(0xFFFBF6EF),
    surface: Color(0xFFFFFFFF),
    surfaceMuted: Color(0xFFF3EBE1),
    borderSubtle: Color(0xFFE6DCD0), // decorative separation only
    outline: Color(0xFF8C7B6E), // 4.1, controls need 3:1
    textPrimary: Color(0xFF2A211C), // 15.8
    textMuted: Color(0xFF6B5D52), // 6.3
    primary: Color(0xFFB4472A), // 5.4
    onPrimary: Color(0xFFFFFFFF), // 5.4 on primary
    streak: Color(0xFFE8890C), // fill only: 2.6, never text on surface
    onStreak: Color(0xFF2A1A05), // 6.4 on streak
    streakInk: Color(0xFFA3540A), // 5.5, streak text and icons
    success: Color(0xFF2E7D5B), // 5.0
    onSuccess: Color(0xFFFFFFFF), // 5.0 on success
    danger: Color(0xFFB0134B), // 6.9, crimson: hue 339 vs primary 13
    onDanger: Color(0xFFFFFFFF), // 6.9 on danger
    dangerInk: Color(0xFFB0134B), // 6.9; 5.9 on surfaceMuted
  );

  static const AppColors dark = AppColors(
    background: Color(0xFF1C1714),
    surface: Color(0xFF27201C), // lighter than background: tone, not shadow
    surfaceMuted: Color(0xFF322925),
    borderSubtle: Color(0xFF4A3E36),
    outline: Color(0xFF7A6A5E), // 3.1
    textPrimary: Color(0xFFF5EDE4), // 13.8
    textMuted: Color(0xFFBBAC9F), // 7.3
    primary: Color(0xFFF08A66), // 6.5
    onPrimary: Color(0xFF2A140B), // 7.1 on primary
    streak: Color(0xFFFFB547), // 9.1
    onStreak: Color(0xFF2A1A05), // 9.6 on streak
    streakInk: Color(0xFFFFB547), // 9.1
    success: Color(0xFF6CCB9C), // 8.1
    onSuccess: Color(0xFF0B2419), // 8.3 on success
    // Deep crimson fill with light text: hue 344 vs primary 16, and the
    // inverse lightness of primary. Fill vs surface is 2.3, so destructive
    // controls always carry a label and icon.
    danger: Color(0xFFB0173F),
    onDanger: Color(0xFFFCEBEF), // 6.0 on danger
    dangerInk: Color(0xFFEF8C9E), // 6.8; 6.0 on surfaceMuted
  );

  final Color background;
  final Color surface;
  final Color surfaceMuted;
  final Color borderSubtle;
  final Color outline;
  final Color textPrimary;
  final Color textMuted;
  final Color primary;
  final Color onPrimary;
  final Color streak;
  final Color onStreak;
  final Color streakInk;
  final Color success;
  final Color onSuccess;
  final Color danger;
  final Color onDanger;

  /// Danger text and icons on surfaces. Never use [danger] for that.
  final Color dangerInk;

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      background: mix(background, other.background),
      surface: mix(surface, other.surface),
      surfaceMuted: mix(surfaceMuted, other.surfaceMuted),
      borderSubtle: mix(borderSubtle, other.borderSubtle),
      outline: mix(outline, other.outline),
      textPrimary: mix(textPrimary, other.textPrimary),
      textMuted: mix(textMuted, other.textMuted),
      primary: mix(primary, other.primary),
      onPrimary: mix(onPrimary, other.onPrimary),
      streak: mix(streak, other.streak),
      onStreak: mix(onStreak, other.onStreak),
      streakInk: mix(streakInk, other.streakInk),
      success: mix(success, other.success),
      onSuccess: mix(onSuccess, other.onSuccess),
      danger: mix(danger, other.danger),
      onDanger: mix(onDanger, other.onDanger),
      dangerInk: mix(dangerInk, other.dangerInk),
    );
  }
}
