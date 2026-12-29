import 'package:material_ui/material_ui.dart';

/// Type scale. Anek Bangla SemiCondensed for headings, numerals and Kaku's
/// lines; Hind Siliguri for reading text. Both cover Bangla and Latin.
///
/// Bangla vowel signs and conjuncts reach far above and below the Latin
/// letters, and Flutter clips ellipsized text to its paragraph box. So the
/// paragraph's outer edges always keep each font's full ascent and descent
/// (Anek Bangla 1.25 + 0.62 em, Hind Siliguri 1.12 + 0.50 em) through
/// [heightBehavior], applied app-wide, while the pitch between lines is
/// tighter. Measured ink in Anek Bangla: top vowel signs reach about 1.0 em,
/// ু ূ ৃ about -0.55 em, so a 1.55 pitch keeps lines from touching (only a
/// candrabindu stacked over a sign directly above ৃ comes close). Single-line
/// headings are unchanged; only wrapped lines move closer. This applies to
/// every locale: goal titles may be Bangla inside the English UI.
abstract final class AppTypography {
  static const String display = 'AnekBangla';
  static const String body = 'HindSiliguri';

  /// Line pitch for Anek Bangla headings (the first and last lines keep the
  /// font's full height, see [heightBehavior]).
  static const double displayHeight = 1.55;
  static const double _bodyHeight = 1.65;

  /// `height` sets the pitch between lines only; the first line's ascent
  /// and the last line's descent stay the font's own, so nothing clips.
  static const TextHeightBehavior heightBehavior = TextHeightBehavior(
    applyHeightToFirstAscent: false,
    applyHeightToLastDescent: false,
  );

  static TextTheme textTheme(Color color, Color muted) {
    TextStyle heading(double size, FontWeight weight) => TextStyle(
      fontFamily: display,
      fontSize: size,
      fontWeight: weight,
      height: displayHeight,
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
      displayLarge: heading(48, FontWeight.w800),
      displayMedium: heading(40, FontWeight.w800),
      displaySmall: heading(34, FontWeight.w800),
      headlineLarge: heading(30, FontWeight.w800),
      headlineMedium: heading(26, FontWeight.w700),
      headlineSmall: heading(22, FontWeight.w700),
      titleLarge: heading(20, FontWeight.w700),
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
  const AppTextStyles({
    required this.numeral,
    required this.numeralSmall,
    required this.hero,
    required this.kaku,
  });

  factory AppTextStyles.forColor(Color color) {
    TextStyle display(double size, FontWeight weight, double height) =>
        TextStyle(
          fontFamily: AppTypography.display,
          fontSize: size,
          fontWeight: weight,
          height: height,
          letterSpacing: 0,
          color: color,
        );
    return AppTextStyles(
      // Digits never reach the conjunct extremes, so numerals sit tighter.
      numeral: display(96, FontWeight.w800, 1.3),
      numeralSmall: display(20, FontWeight.w700, 1.4),
      hero: display(40, FontWeight.w800, AppTypography.displayHeight),
      kaku: display(16, FontWeight.w700, AppTypography.displayHeight),
    );
  }

  /// Large standalone numbers: the timer, the streak count. Digits are
  /// proportional in both fonts; see `TimeDisplay`.
  final TextStyle numeral;
  final TextStyle numeralSmall;

  /// The screen's focal words: the unfinished goal, an empty state's line.
  final TextStyle hero;

  /// Kaku's speech.
  final TextStyle kaku;

  @override
  AppTextStyles copyWith({
    TextStyle? numeral,
    TextStyle? numeralSmall,
    TextStyle? hero,
    TextStyle? kaku,
  }) {
    return AppTextStyles(
      numeral: numeral ?? this.numeral,
      numeralSmall: numeralSmall ?? this.numeralSmall,
      hero: hero ?? this.hero,
      kaku: kaku ?? this.kaku,
    );
  }

  @override
  AppTextStyles lerp(AppTextStyles? other, double t) {
    if (other == null) return this;
    return AppTextStyles(
      numeral: TextStyle.lerp(numeral, other.numeral, t)!,
      numeralSmall: TextStyle.lerp(numeralSmall, other.numeralSmall, t)!,
      hero: TextStyle.lerp(hero, other.hero, t)!,
      kaku: TextStyle.lerp(kaku, other.kaku, t)!,
    );
  }
}
