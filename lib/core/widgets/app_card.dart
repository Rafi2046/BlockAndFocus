import 'package:material_ui/material_ui.dart';

import '../theme/theme_context.dart';

/// A raised surface. Separated from the background by tone and a subtle
/// border as well as shadow, so it still reads in dark mode.
class AppCard extends StatelessWidget {
  const AppCard({super.key, required this.child, this.onTap, this.padding});

  final Widget child;
  final VoidCallback? onTap;

  /// Defaults to `spacing.lg` on every side.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final radius = context.radii.lgAll;
    final elevation = context.elevation;
    final content = Padding(
      padding: padding ?? EdgeInsets.all(context.spacing.lg),
      child: child,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: radius,
        border: Border.all(
          color: colors.borderSubtle,
          width: elevation.borderWidth,
        ),
        boxShadow: elevation.low,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: onTap == null
            ? content
            : InkWell(onTap: onTap, borderRadius: radius, child: content),
      ),
    );
  }
}
