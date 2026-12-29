import 'package:material_ui/material_ui.dart';

import '../theme/theme_context.dart';

/// A raised surface, for things that actually float (see the design skill):
/// most content groups with space and [HairlineRow]s instead. Separated from
/// the background by tone and a subtle border, never by shadow alone.
class AppCard extends StatelessWidget {
  const AppCard({super.key, required this.child, this.onTap, this.padding});

  final Widget child;
  final VoidCallback? onTap;

  /// Defaults to `spacing.lg` on every side.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final radius = context.radii.mdAll;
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
