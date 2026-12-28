import 'package:material_ui/material_ui.dart';

import 'accent_palette.dart';
import 'app_colors.dart';
import 'app_elevation.dart';
import 'app_motion.dart';
import 'app_radii.dart';
import 'app_spacing.dart';
import 'app_typography.dart';

/// Short access to the design tokens: `context.colors.primary`,
/// `context.spacing.lg`, `context.motion.resolve(...)`.
extension ThemeTokens on BuildContext {
  ThemeData get _theme => Theme.of(this);

  AppColors get colors => _theme.extension<AppColors>()!;
  AppSpacing get spacing => _theme.extension<AppSpacing>()!;
  AppRadii get radii => _theme.extension<AppRadii>()!;
  AppElevation get elevation => _theme.extension<AppElevation>()!;
  AppMotion get motion => _theme.extension<AppMotion>()!;
  AppTextStyles get textStyles => _theme.extension<AppTextStyles>()!;
  AccentPalette get accents => _theme.extension<AccentPalette>()!;
  TextTheme get textTheme => _theme.textTheme;
}
