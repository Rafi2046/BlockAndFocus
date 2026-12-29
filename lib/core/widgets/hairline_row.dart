import 'package:material_ui/material_ui.dart';

import '../theme/theme_context.dart';

/// A list row separated by a hairline above it: Kaku groups with lines and
/// space, not cards. At least 56dp tall; tappable when [onTap] is given.
class HairlineRow extends StatelessWidget {
  const HairlineRow({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final content = ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: spacing.minTouchTarget + spacing.sm,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: spacing.sm),
        child: child,
      ),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: context.colors.borderSubtle,
            width: context.elevation.borderWidth,
          ),
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: onTap == null ? content : InkWell(onTap: onTap, child: content),
      ),
    );
  }
}
