import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';

/// The focal block's actions: Start (or Continue / Back to session) with
/// "Mark as done" as a secondary action; or the done state with an optional
/// same-day undo. Colors come from the surrounding theme (see FocalBlock).
class GoalCardActions extends StatelessWidget {
  const GoalCardActions({
    super.key,
    required this.isDone,
    required this.canUndo,
    required this.hasProgress,
    required this.inSession,
    required this.onStart,
    required this.onMarkDone,
    required this.onUndo,
  });

  final bool isDone;
  final bool canUndo;

  /// Some time is already recorded today.
  final bool hasProgress;

  /// This goal's session is active.
  final bool inSession;
  final VoidCallback onStart;
  final VoidCallback onMarkDone;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (!isDone) {
      // Side by side when they fit; stacked at large text sizes.
      return OverflowBar(
        spacing: context.spacing.sm,
        overflowSpacing: context.spacing.sm,
        alignment: MainAxisAlignment.spaceBetween,
        children: [
          AppButton(
            label: inSession
                ? l10n.goalBackToSession
                : hasProgress
                ? l10n.goalContinue
                : l10n.goalStart,
            icon: inSession ? Icons.timelapse_sharp : Icons.play_arrow_sharp,
            onPressed: onStart,
          ),
          AppButton(
            label: l10n.goalMarkDone,
            icon: Icons.check_box_outline_blank_sharp,
            variant: AppButtonVariant.text,
            onPressed: onMarkDone,
          ),
        ],
      );
    }
    final success = context.colors.success;
    return Row(
      children: [
        Icon(Icons.check_box_sharp, color: success),
        SizedBox(width: context.spacing.sm),
        Expanded(
          child: Text(
            l10n.goalDoneLabel,
            style: context.textTheme.labelLarge?.copyWith(color: success),
          ),
        ),
        if (canUndo)
          AppButton(
            label: l10n.goalUndo,
            icon: Icons.undo_sharp,
            variant: AppButtonVariant.text,
            onPressed: onUndo,
          ),
      ],
    );
  }
}
