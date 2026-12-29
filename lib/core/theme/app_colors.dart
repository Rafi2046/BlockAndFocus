import 'package:material_ui/material_ui.dart';

/// "Kaku": concrete, soot and one signal yellow. Contrast ratios (WCAG 2.1)
/// are against `background` unless stated; every text pair meets AA (4.5:1).
/// See `.claude/skills/lege-thako-design/SKILL.md` for usage rules.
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
    required this.signal,
    required this.onSignal,
    required this.streak,
    required this.onStreak,
    required this.streakInk,
    required this.success,
    required this.onSuccess,
    required this.danger,
    required this.onDanger,
    required this.dangerInk,
    required this.crow,
    required this.crowShade,
    required this.crowEdge,
  });

  static const AppColors light = AppColors(
    background: Color(0xFFECEDE8), // concrete
    surface: Color(0xFFF8F8F5),
    surfaceMuted: Color(0xFFDFE0DA),
    borderSubtle: Color(0xFFC9CBC3), // decorative separation only
    outline: Color(0xFF6F7480), // 4.0; 4.4 on surface; controls need 3:1
    textPrimary: Color(0xFF17181C), // 15.1; 16.7 on surface
    textMuted: Color(0xFF4F6274), // 5.4; 5.9 on surface, 4.8 on muted
    primary: Color(0xFF17181C), // soot buttons and links
    onPrimary: Color(0xFFF4D21F), // 11.9 on primary
    signal: Color(0xFFF4D21F), // fill only: the one focal block
    onSignal: Color(0xFF17181C), // 11.9 on signal
    // Amber, apart from signal yellow so streak UI never looks like a CTA.
    streak: Color(0xFFF5A524), // fill only, never text on light surfaces
    onStreak: Color(0xFF17181C), // 8.7 on streak
    streakInk: Color(0xFF8A4B00), // 5.8; 6.4 on surface
    success: Color(0xFF1B6E45), // 5.3; 5.9 on surface
    onSuccess: Color(0xFFFFFFFF), // 6.2 on success
    danger: Color(0xFFB0134B), // 5.9, crimson, apart from soot and yellow
    onDanger: Color(0xFFFFFFFF), // 6.9 on danger
    dangerInk: Color(0xFFB0134B), // 5.9; 6.5 on surface, 5.2 on muted
    crow: Color(0xFF17181C),
    crowShade: Color(0xFF3A3D46),
    crowEdge: Color(0x00000000), // the soot body already reads on concrete
  );

  static const AppColors dark = AppColors(
    background: Color(0xFF101114),
    surface: Color(0xFF1A1C20), // lighter than background: tone, not shadow
    surfaceMuted: Color(0xFF24272C),
    borderSubtle: Color(0xFF33363E),
    outline: Color(0xFF7A808C), // 4.8; 4.3 on surface
    textPrimary: Color(0xFFF1F0EC), // 16.6; 15.0 on surface
    textMuted: Color(0xFF8FA3B5), // 7.3; 6.6 on surface, 5.8 on muted
    // Chalk, not yellow: yellow comes only from [signal], once per screen.
    primary: Color(0xFFF1F0EC), // 16.6; 15.0 on surface
    onPrimary: Color(0xFF17181C), // 15.5 on primary
    signal: Color(0xFFF4D21F),
    onSignal: Color(0xFF17181C), // 11.9 on signal
    streak: Color(0xFFFFB547), // 10.8
    onStreak: Color(0xFF17181C), // 10.1 on streak
    streakInk: Color(0xFFFFB547), // 10.8; 9.7 on surface
    success: Color(0xFF5FC48F), // 8.8; 7.9 on surface
    onSuccess: Color(0xFF0B2419), // 7.6 on success
    // Deep crimson fill with light text. Fill vs surface is low, so
    // destructive controls always carry a label and icon.
    danger: Color(0xFFB0173F),
    onDanger: Color(0xFFFCEBEF), // 6.0 on danger
    dangerInk: Color(0xFFEF8C9E), // 7.2 on surface; 6.4 on muted
    crow: Color(0xFF1E2026),
    crowShade: Color(0xFF3A3D46),
    crowEdge: Color(0xFF6B7380), // outlines the dark crow on a dark page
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

  /// The one focal fill per screen. Never text on light surfaces.
  final Color signal;
  final Color onSignal;
  final Color streak;
  final Color onStreak;
  final Color streakInk;
  final Color success;
  final Color onSuccess;
  final Color danger;
  final Color onDanger;

  /// Danger text and icons on surfaces. Never use [danger] for that.
  final Color dangerInk;

  /// Kaku the crow: body, wing and tail, and an outline for dark pages.
  final Color crow;
  final Color crowShade;
  final Color crowEdge;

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
      signal: mix(signal, other.signal),
      onSignal: mix(onSignal, other.onSignal),
      streak: mix(streak, other.streak),
      onStreak: mix(onStreak, other.onStreak),
      streakInk: mix(streakInk, other.streakInk),
      success: mix(success, other.success),
      onSuccess: mix(onSuccess, other.onSuccess),
      danger: mix(danger, other.danger),
      onDanger: mix(onDanger, other.onDanger),
      dangerInk: mix(dangerInk, other.dangerInk),
      crow: mix(crow, other.crow),
      crowShade: mix(crowShade, other.crowShade),
      crowEdge: mix(crowEdge, other.crowEdge),
    );
  }
}
