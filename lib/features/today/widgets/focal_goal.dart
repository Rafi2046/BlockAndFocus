import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/kaku/kaku.dart';
import '../../../core/widgets/kaku/kaku_says.dart';
import '../../focus/domain/focus_session.dart';
import '../view_models/today_state.dart';
import '../../../core/widgets/focal_block.dart';
import 'goal_card_actions.dart';
import 'goal_progress_ring.dart';

/// The goal to do now: Kaku perched on a yellow block with the title in
/// hero type, its target, live progress and the actions.
class FocalGoal extends StatelessWidget {
  const FocalGoal({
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
    final l10n = context.l10n;
    final spacing = context.spacing;
    final target = item.log?.targetMinutes ?? item.goal.targetMinutes;
    final hasProgress = (item.log?.completedSeconds ?? 0) > 0;
    final inSession = session != null;
    final line = inSession
        ? l10n.kakuRunning
        : hasProgress
        ? l10n.kakuStarted
        : l10n.kakuNotStarted;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(right: spacing.lg),
          child: KakuSays(
            line: line,
            pose: inSession ? KakuPose.watching : KakuPose.shouting,
          ),
        ),
        FocalBlock(
          child: InkWell(
            onTap: onOpen,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(item.goal.title, style: context.textStyles.hero),
                Text(
                  l10n.goalMinutes(target),
                  style: context.textTheme.titleMedium,
                ),
                if (hasProgress || inSession) ...[
                  SizedBox(height: spacing.sm),
                  GoalProgressBar(item: item, session: session),
                ],
                SizedBox(height: spacing.md),
                GoalCardActions(
                  isDone: item.isDone,
                  canUndo: canUndo,
                  hasProgress: hasProgress,
                  inSession: inSession,
                  onStart: onStart,
                  onMarkDone: onMarkDone,
                  onUndo: onUndo,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
