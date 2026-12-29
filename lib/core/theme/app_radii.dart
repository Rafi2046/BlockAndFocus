import 'package:material_ui/material_ui.dart';

/// Corner radii. Kaku is sharp: 2-4dp corners, no pills. The focal block
/// adds a beak-cut corner ([beak]).
@immutable
final class AppRadii extends ThemeExtension<AppRadii> {
  const AppRadii();

  static const AppRadii standard = AppRadii();

  final Radius sm = const Radius.circular(2);
  final Radius md = const Radius.circular(4);
  final Radius lg = const Radius.circular(12);

  /// Size of the bevelled bottom-right corner on the focal block.
  final Radius beak = const Radius.circular(22);

  BorderRadius get smAll => BorderRadius.all(sm);
  BorderRadius get mdAll => BorderRadius.all(md);
  BorderRadius get lgAll => BorderRadius.all(lg);

  /// The focal block's shape: square corners with one beak cut.
  ShapeBorder get beakShape => BeveledRectangleBorder(
    borderRadius: BorderRadius.only(bottomRight: beak),
  );

  /// Top corners only, for bottom sheets.
  BorderRadius get sheet => BorderRadius.vertical(top: lg);

  @override
  AppRadii copyWith() => this;

  @override
  AppRadii lerp(AppRadii? other, double t) => this;
}
