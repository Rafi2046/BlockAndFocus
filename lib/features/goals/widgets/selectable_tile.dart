import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';

/// A 48dp+ tappable option that shows selection with a check, not color
/// alone, and reports it to screen readers.
class SelectableTile extends StatelessWidget {
  const SelectableTile({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    required this.child,
    this.background,
    this.circle = false,
    this.size,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;
  final Color? background;
  final bool circle;

  /// Defaults to a little over the minimum touch target.
  final double? size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final size =
        this.size ?? context.spacing.minTouchTarget + context.spacing.sm;
    final shape = circle
        ? const CircleBorder()
        : RoundedRectangleBorder(borderRadius: context.radii.mdAll);
    return Semantics(
      label: label,
      selected: selected,
      button: true,
      excludeSemantics: true,
      child: Material(
        color: background ?? colors.surfaceMuted,
        shape: shape.copyWith(
          side: BorderSide(
            color: selected ? colors.primary : colors.borderSubtle,
            width: selected ? 3 : 1,
          ),
        ),
        child: InkWell(
          customBorder: shape,
          onTap: onTap,
          child: SizedBox.square(
            dimension: size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                child,
                if (selected)
                  Positioned(
                    right: 2,
                    bottom: 2,
                    child: Tooltip(
                      message: context.l10n.selectedLabel,
                      child: Icon(
                        Icons.check_circle_rounded,
                        size: context.spacing.lg,
                        color: colors.primary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
