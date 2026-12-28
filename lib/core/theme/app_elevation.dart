import 'package:material_ui/material_ui.dart';

/// Elevation as shadows. In dark mode shadows are barely visible, so raised
/// surfaces also get a lighter tone ([AppColors.surface]) and a subtle border;
/// see [AppElevation.dark].
@immutable
final class AppElevation extends ThemeExtension<AppElevation> {
  const AppElevation({
    required this.shadowColor,
    required this.borderWidth,
  });

  static const AppElevation light = AppElevation(
    shadowColor: Color(0x1F3B2416),
    borderWidth: 1,
  );

  static const AppElevation dark = AppElevation(
    shadowColor: Color(0x66000000),
    borderWidth: 1,
  );

  final Color shadowColor;

  /// Width of the subtle border drawn around raised surfaces.
  final double borderWidth;

  List<BoxShadow> get none => const [];

  List<BoxShadow> get low => [
    BoxShadow(color: shadowColor, blurRadius: 4, offset: const Offset(0, 1)),
  ];

  List<BoxShadow> get medium => [
    BoxShadow(color: shadowColor, blurRadius: 12, offset: const Offset(0, 4)),
  ];

  List<BoxShadow> get high => [
    BoxShadow(color: shadowColor, blurRadius: 24, offset: const Offset(0, 8)),
  ];

  @override
  AppElevation copyWith({Color? shadowColor, double? borderWidth}) {
    return AppElevation(
      shadowColor: shadowColor ?? this.shadowColor,
      borderWidth: borderWidth ?? this.borderWidth,
    );
  }

  @override
  AppElevation lerp(AppElevation? other, double t) {
    if (other == null) return this;
    return AppElevation(
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
      borderWidth: borderWidth,
    );
  }
}
