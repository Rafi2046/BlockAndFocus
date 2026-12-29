import 'package:material_ui/material_ui.dart';

import '../theme/theme_context.dart';

/// Shared layout for [EmptyState] and [ErrorState]: left-aligned and
/// top-weighted, art first, then a big line, the explanation and one action.
/// Scrolls so long Bangla copy at large text sizes never overflows.
class StateLayout extends StatelessWidget {
  const StateLayout({
    super.key,
    required this.art,
    required this.title,
    required this.message,
    this.titleStyle,
    this.action,
    this.liveRegion = false,
  });

  /// Kaku, or an icon for errors.
  final Widget art;
  final String title;
  final String message;

  /// Defaults to `headlineLarge`.
  final TextStyle? titleStyle;
  final Widget? action;
  final bool liveRegion;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final textTheme = context.textTheme;
    final button = action;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        spacing.xl,
        spacing.xxl,
        spacing.xl,
        spacing.xl,
      ),
      child: Semantics(
        liveRegion: liveRegion,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            IconTheme.merge(
              data: IconThemeData(size: spacing.xxxl),
              child: art,
            ),
            SizedBox(height: spacing.lg),
            Semantics(
              header: true,
              child: Text(title, style: titleStyle ?? textTheme.headlineLarge),
            ),
            SizedBox(height: spacing.sm),
            Text(
              message,
              style: textTheme.bodyLarge?.copyWith(
                color: context.colors.textMuted,
              ),
            ),
            if (button != null) ...[SizedBox(height: spacing.xl), button],
          ],
        ),
      ),
    );
  }
}
