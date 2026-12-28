import 'package:material_ui/material_ui.dart';

/// Corner radii. Generous and soft for a warm, friendly feel.
@immutable
final class AppRadii extends ThemeExtension<AppRadii> {
  const AppRadii();

  static const AppRadii standard = AppRadii();

  final Radius sm = const Radius.circular(8);
  final Radius md = const Radius.circular(12);
  final Radius lg = const Radius.circular(20);
  final Radius pill = const Radius.circular(999);

  BorderRadius get smAll => BorderRadius.all(sm);
  BorderRadius get mdAll => BorderRadius.all(md);
  BorderRadius get lgAll => BorderRadius.all(lg);
  BorderRadius get pillAll => BorderRadius.all(pill);

  /// Top corners only, for bottom sheets.
  BorderRadius get sheet => BorderRadius.vertical(top: lg);

  @override
  AppRadii copyWith() => this;

  @override
  AppRadii lerp(AppRadii? other, double t) => this;
}
