import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';
import '../../focus/domain/focus_session.dart';
import '../../goals/widgets/goal_icon_badge.dart';
import '../view_models/today_state.dart';
import 'goal_card_actions.dart';
import 'goal_progress_ring.dart';

/// A goal scheduled today: icon, title, target, progress and actions.
class GoalCard extends StatelessWidget {
  const GoalCard({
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

  /// This goal's active session for today, if any.
  final FocusSession? session;
  final VoidCallback onOpen;
  final VoidCallback onStart;
  final VoidCallback onMarkDone;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    final goal = item.goal;
    final spacing = context.spacing;
    final colors = context.colors;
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
              GoalProgressRing(item: item, session: session),
            ],
          ),
          SizedBox(height: spacing.md),
          GoalCardActions(
            isDone: item.isDone,
            canUndo: canUndo,
            hasProgress: (item.log?.completedSeconds ?? 0) > 0,
            inSession: session != null,
            onStart: onStart,
            onMarkDone: onMarkDone,
            onUndo: onUndo,
          ),
        ],
      ),
    );
  }
}
