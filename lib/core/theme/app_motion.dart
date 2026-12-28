import 'package:material_ui/material_ui.dart';

/// Durations and curves. Calm by default; playful moments use [emphasized].
///
/// Always pass durations through [resolve] so the system "remove animations"
/// setting is respected.
@immutable
final class AppMotion extends ThemeExtension<AppMotion> {
  const AppMotion();

  static const AppMotion standard = AppMotion();

  final Duration short = const Duration(milliseconds: 150);
  final Duration medium = const Duration(milliseconds: 250);
  final Duration long = const Duration(milliseconds: 400);

  final Curve standardCurve = Curves.easeOutCubic;
  final Curve emphasized = Curves.easeOutBack;

  /// [duration], or zero when the user asked the system to reduce motion.
  Duration resolve(BuildContext context, Duration duration) {
    return reduceMotion(context) ? Duration.zero : duration;
  }

  static bool reduceMotion(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  @override
  AppMotion copyWith() => this;

  @override
  AppMotion lerp(AppMotion? other, double t) => this;
}
