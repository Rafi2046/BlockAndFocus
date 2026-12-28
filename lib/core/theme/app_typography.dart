import 'package:material_ui/material_ui.dart';

/// Type scale. Baloo Da 2 for headings, Hind Siliguri for reading text; both
/// cover Bangla and Latin.
///
/// Line heights are at or above each font's natural ascent + descent
/// (Baloo Da 2: 1.68, Hind Siliguri: 1.62). Bangla vowel signs and conjuncts
/// reach those extremes, and Flutter clips ellipsized text to its line box.
/// Goal titles may be Bangla inside the English UI, so this applies to every
/// locale.
abstract final class AppTypography {
  static const String display = 'BalooDa2';
  static const String body = 'HindSiliguri';

  static const double _displayHeight = 1.7;
  static const double _bodyHeight = 1.65;

  static TextTheme textTheme(Color color, Color muted) {
    TextStyle heading(double size, FontWeight weight) => TextStyle(
      fontFamily: display,
      fontSize: size,
      fontWeight: weight,
      height: _displayHeight,
      letterSpacing: 0,
      color: color,
    );
    TextStyle text(double size, FontWeight weight, [Color? tint]) => TextStyle(
      fontFamily: body,
      fontSize: size,
      fontWeight: weight,
      height: _bodyHeight,
      letterSpacing: 0,
      color: tint ?? color,
    );

    return TextTheme(
      displayLarge: heading(48, FontWeight.w700),
      displayMedium: heading(40, FontWeight.w700),
      displaySmall: heading(34, FontWeight.w700),
      headlineLarge: heading(30, FontWeight.w700),
      headlineMedium: heading(26, FontWeight.w600),
      headlineSmall: heading(22, FontWeight.w600),
      titleLarge: heading(20, FontWeight.w600),
      titleMedium: text(16, FontWeight.w600),
      titleSmall: text(14, FontWeight.w600),
      bodyLarge: text(16, FontWeight.w400),
      bodyMedium: text(14, FontWeight.w400),
      bodySmall: text(12, FontWeight.w400, muted),
      labelLarge: text(15, FontWeight.w600),
      labelMedium: text(13, FontWeight.w500),
      labelSmall: text(12, FontWeight.w500, muted),
    );
  }
}

/// Styles with no Material [TextTheme] role.
@immutable
final class AppTextStyles extends ThemeExtension<AppTextStyles> {
  const AppTextStyles({required this.numeral, required this.numeralSmall});

  factory AppTextStyles.forColor(Color color) => AppTextStyles(
    numeral: TextStyle(
      fontFamily: AppTypography.display,
      fontSize: 56,
      fontWeight: FontWeight.w700,
      height: 1.4,
      letterSpacing: 0,
      color: color,
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
    numeralSmall: TextStyle(
      fontFamily: AppTypography.display,
      fontSize: 20,
      fontWeight: FontWeight.w700,
      height: 1.4,
      letterSpacing: 0,
      color: color,
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
  );

  /// Large standalone numbers: the streak count, the timer. `tnum` only
  /// steadies Latin digits; see CLAUDE.md for Bangla.
  final TextStyle numeral;
  final TextStyle numeralSmall;

  @override
  AppTextStyles copyWith({TextStyle? numeral, TextStyle? numeralSmall}) {
    return AppTextStyles(
      numeral: numeral ?? this.numeral,
      numeralSmall: numeralSmall ?? this.numeralSmall,
    );
  }

  @override
  AppTextStyles lerp(AppTextStyles? other, double t) {
    if (other == null) return this;
    return AppTextStyles(
      numeral: TextStyle.lerp(numeral, other.numeral, t)!,
      numeralSmall: TextStyle.lerp(numeralSmall, other.numeralSmall, t)!,
    );
  }
}
