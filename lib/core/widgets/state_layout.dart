import 'package:material_ui/material_ui.dart';

import '../theme/theme_context.dart';

/// Shared centered layout for [EmptyState] and [ErrorState]. Scrolls so long
/// Bangla copy at large text sizes never overflows.
class StateLayout extends StatelessWidget {
  const StateLayout({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
    this.liveRegion = false,
  });

  final Widget icon;
  final String title;
  final String message;
  final Widget? action;
  final bool liveRegion;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final textTheme = context.textTheme;
    final button = action;
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(spacing.xl),
        child: Semantics(
          liveRegion: liveRegion,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconTheme.merge(
                data: IconThemeData(size: spacing.xxxl),
                child: icon,
              ),
              SizedBox(height: spacing.lg),
              Text(
                title,
                style: textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: spacing.sm),
              Text(
                message,
                style: textTheme.bodyLarge?.copyWith(
                  color: context.colors.textMuted,
                ),
                textAlign: TextAlign.center,
              ),
              if (button != null) ...[SizedBox(height: spacing.xl), button],
            ],
          ),
        ),
      ),
    );
  }
}
