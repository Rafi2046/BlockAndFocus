import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/hairline_row.dart';
import '../../focus/domain/focus_session.dart';
import '../../goals/widgets/goal_icon_badge.dart';
import '../view_models/today_state.dart';
import 'goal_progress_ring.dart';
import 'goal_row_actions.dart';

/// A goal that isn't the focal one: a quiet hairline row. Done goals recede
/// into muted text with a small green tick.
class GoalRow extends StatelessWidget {
  const GoalRow({
    super.key,
    required this.item,
    required this.canUndo,
    required this.onOpen,
    required this.onStart,
    required this.onMarkDone,
    required this.onUndo,
    this.session,
  });

  final TodayItem item;
  final bool canUndo;
  final FocusSession? session;
  final VoidCallback onOpen;
  final VoidCallback onStart;
  final VoidCallback onMarkDone;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final target = item.log?.targetMinutes ?? item.goal.targetMinutes;
    final done = item.isDone;
    final hasProgress = (item.log?.completedSeconds ?? 0) > 0;
    return HairlineRow(
      onTap: onOpen,
      child: Row(
        children: [
          GoalIconBadge(icon: item.goal.icon, color: item.goal.color, size: 40),
          SizedBox(width: spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.goal.title,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: done ? colors.textMuted : colors.textPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  context.l10n.goalMinutes(target),
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          if (!done && hasProgress) ...[
            GoalProgressRing(item: item, session: session),
            SizedBox(width: spacing.xs),
          ],
          GoalRowActions(
            isDone: done,
            canUndo: canUndo,
            onStart: onStart,
            onMarkDone: onMarkDone,
            onUndo: onUndo,
          ),
        ],
      ),
    );
  }
}
