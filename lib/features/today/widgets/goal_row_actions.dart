import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';

/// A quiet row's actions. Pending: start and mark as done, as 48dp icon
/// buttons with tooltips so the row stays compact at any text size. Done: a
/// green tick and, the same day after a manual completion, undo.
class GoalRowActions extends StatelessWidget {
  const GoalRowActions({
    super.key,
    required this.isDone,
    required this.canUndo,
    required this.onStart,
    required this.onMarkDone,
    required this.onUndo,
  });

  final bool isDone;
  final bool canUndo;
  final VoidCallback onStart;
  final VoidCallback onMarkDone;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    if (isDone) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            label: l10n.goalDoneLabel,
            child: Icon(Icons.check_sharp, color: colors.success),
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
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: l10n.goalMarkDone,
          icon: const Icon(Icons.check_sharp),
          color: colors.textMuted,
          onPressed: onMarkDone,
        ),
        IconButton.outlined(
          tooltip: l10n.goalStart,
          icon: const Icon(Icons.play_arrow_sharp),
          color: colors.textPrimary,
          style: IconButton.styleFrom(
            side: BorderSide(color: colors.outline),
            shape: RoundedRectangleBorder(borderRadius: context.radii.mdAll),
          ),
          onPressed: onStart,
        ),
      ],
    );
  }
}
