import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../goals/widgets/goal_icon_badge.dart';
import '../view_models/today_state.dart';
import 'goal_card_actions.dart';

/// A goal scheduled today: icon, title, target, progress and actions.
class GoalCard extends StatelessWidget {
  const GoalCard({
    super.key,
    required this.item,
    required this.canUndo,
    required this.onOpen,
    required this.onMarkDone,
    required this.onUndo,
  });

  final TodayItem item;
  final bool canUndo;
  final VoidCallback onOpen;
  final VoidCallback onMarkDone;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final goal = item.goal;
    final spacing = context.spacing;
    final colors = context.colors;
    final tone = context.accents.of(goal.color.name);
    final target = item.log?.targetMinutes ?? goal.targetMinutes;
    return AppCard(
      onTap: onOpen,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              GoalIconBadge(icon: goal.icon, color: goal.color),
              SizedBox(width: spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.title,
                      style: context.textTheme.titleMedium,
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
              SizedBox(width: spacing.sm),
              ProgressRing(
                value: item.isDone ? 1 : item.log?.progress ?? 0,
                size: spacing.xxxl,
                strokeWidth: spacing.xs + 1,
                color: item.isDone ? colors.success : tone.ink,
                child: item.isDone
                    ? Icon(Icons.check_rounded, color: colors.success)
                    : null,
              ),
            ],
          ),
          SizedBox(height: spacing.md),
          GoalCardActions(
            isDone: item.isDone,
            canUndo: canUndo,
            onMarkDone: onMarkDone,
            onUndo: onUndo,
          ),
        ],
      ),
    );
  }
}
