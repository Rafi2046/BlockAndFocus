import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/progress_ring.dart';
import '../domain/focus_session.dart';
import '../view_models/focus_view_model.dart';

/// Shown once a session is over: reached its target, or ended.
class FinishedFocusBody extends StatelessWidget {
  const FinishedFocusBody({
    super.key,
    required this.view,
    required this.onDone,
    this.celebration,
  });

  static const double ringSize = 160;

  final FocusView view;
  final VoidCallback onDone;

  /// Decorates a completed session's ring (see CompletionCelebration).
  final Widget Function(Widget ring)? celebration;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final spacing = context.spacing;
    final completed = view.session.state == SessionState.completed;
    final ring = ProgressRing(
      value: completed ? 1 : view.session.progressAt(DateTime.now().toUtc()),
      size: ringSize,
      strokeWidth: 10,
      color: completed ? colors.success : colors.textMuted,
      child: Icon(
        completed ? Icons.check_rounded : Icons.stop_rounded,
        size: 64,
        color: completed ? colors.success : colors.textMuted,
      ),
    );
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(spacing.xl),
        child: Column(
          children: [
            if (completed && celebration != null) celebration!(ring) else ring,
            SizedBox(height: spacing.xl),
            Text(
              completed ? l10n.focusCompleteTitle : l10n.focusEndedTitle,
              style: context.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: spacing.sm),
            Text(
              completed ? l10n.focusCompleteBody : l10n.focusEndedBody,
              style: context.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: spacing.xxl),
            AppButton(label: l10n.focusDone, onPressed: onDone, expand: true),
          ],
        ),
      ),
    );
  }
}
