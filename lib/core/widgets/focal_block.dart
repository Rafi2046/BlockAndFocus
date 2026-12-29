import 'package:material_ui/material_ui.dart';

import '../theme/theme_context.dart';

/// The one signal-yellow block on a screen, with its beak-cut corner. Inside
/// it, primary buttons turn soot with yellow text and text buttons and
/// text turn soot, so shared widgets read correctly in both themes.
class FocalBlock extends StatelessWidget {
  const FocalBlock({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final theme = Theme.of(context);
    final ink = colors.onSignal;
    return Theme(
      data: theme.copyWith(
        colorScheme: theme.colorScheme.copyWith(
          primary: ink,
          onPrimary: colors.signal,
          onSurface: ink,
        ),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(color: ink),
        child: IconTheme.merge(
          data: IconThemeData(color: ink),
          child: Material(
            color: colors.signal,
            shape: context.radii.beakShape,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                spacing.lg,
                spacing.md,
                spacing.lg,
                spacing.lg,
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
