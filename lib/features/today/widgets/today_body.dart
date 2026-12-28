import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/result_feedback.dart';
import '../../focus/view_models/session_supervisor.dart';
import '../../focus/widgets/start_focus.dart';
import '../view_models/today_state.dart';
import '../view_models/today_view_model.dart';
import 'all_done_banner.dart';
import 'goal_card.dart';
import 'not_today_list.dart';
import 'today_header.dart';

/// The loaded Today screen: no goals, nothing today, or today's cards.
class TodayBody extends ConsumerWidget {
  const TodayBody({super.key, required this.state});

  final TodayState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    if (state.hasNoGoals) {
      return EmptyState(
        title: l10n.todayEmptyTitle,
        message: l10n.todayEmptyMessage,
        actionLabel: l10n.addGoal,
        onAction: () => context.push(Routes.goalNew),
      );
    }
    final spacing = context.spacing;
    final vm = ref.read(todayViewModelProvider.notifier);
    final active = ref.watch(sessionSupervisorProvider);
    void open(int id) => context.push(Routes.goalDetails(id));
    final gap = SizedBox(height: spacing.lg);

    return ListView(
      padding: EdgeInsets.fromLTRB(
        spacing.screen,
        spacing.sm,
        spacing.screen,
        spacing.xxxl * 2,
      ),
      children: [
        TodayHeader(state: state),
        gap,
        if (state.nothingToday) ...[
          EmptyState(
            icon: Icons.self_improvement_rounded,
            title: l10n.todayNothingTitle,
            message: l10n.todayNothingMessage,
          ),
          NotTodayList(
            goals: state.notToday,
            today: state.date,
            onOpen: (goal) => open(goal.id),
          ),
        ],
        if (state.allDone) ...[const AllDoneBanner(), gap],
        for (final item in state.items) ...[
          GoalCard(
            item: item,
            canUndo: item.log?.canUndoOn(state.date) ?? false,
            session:
                active?.goalId == item.goal.id && active?.date == state.date
                ? active
                : null,
            onOpen: () => open(item.goal.id),
            onStart: () => startFocus(context, ref, item.goal.id),
            onMarkDone: () =>
                runWithFeedback(context, vm.markDone(item.goal.id)),
            onUndo: () => runWithFeedback(context, vm.undo(item.goal.id)),
          ),
          SizedBox(height: spacing.md),
        ],
      ],
    );
  }
}
