import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_context.dart';

/// A labelled editor field with an optional inline error below it.
class EditorSection extends StatelessWidget {
  const EditorSection({
    super.key,
    required this.label,
    required this.child,
    this.error,
  });

  final String label;
  final Widget child;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final message = error;
    return Padding(
      padding: EdgeInsets.only(bottom: spacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          child,
          if (message != null) InlineError(message: message),
        ],
      ),
    );
  }
}

/// Error text with an icon, announced to screen readers.
class InlineError extends StatelessWidget {
  const InlineError({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final ink = context.colors.dangerInk;
    return Semantics(
      liveRegion: true,
      child: Padding(
        padding: EdgeInsets.only(top: context.spacing.sm),
        child: Row(
          children: [
            Icon(Icons.error_outline_rounded, color: ink),
            SizedBox(width: context.spacing.xs),
            Expanded(
              child: Text(
                message,
                style: context.textTheme.bodyMedium?.copyWith(color: ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
