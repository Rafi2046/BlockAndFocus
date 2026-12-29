import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/kaku/kaku.dart';
import '../../../core/widgets/result_feedback.dart';
import '../../focus/domain/focus_session.dart';
import '../../focus/view_models/session_supervisor.dart';
import '../../focus/widgets/start_focus.dart';
import '../view_models/today_state.dart';
import '../view_models/today_view_model.dart';
import 'add_goal_row.dart';
import 'mark_done_with_undo.dart';
import 'all_done_banner.dart';
import 'goal_card.dart';
import 'not_today_list.dart';
import 'today_header.dart';

/// The loaded Today screen: no goals, nothing today, or today's goals with
/// one focal goal and quiet rows.
class TodayBody extends ConsumerWidget {
  const TodayBody({super.key, required this.state});

  final TodayState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    if (state.hasNoGoals) {
      return EmptyState(
        pose: KakuPose.shouting,
        kakuLine: l10n.kakuEmpty,
        title: l10n.todayEmptyTitle,
        message: l10n.todayEmptyMessage,
        actionLabel: l10n.addGoal,
        actionIcon: Icons.add_sharp,
        onAction: () => context.push(Routes.goalNew),
      );
    }
    final spacing = context.spacing;
    final vm = ref.read(todayViewModelProvider.notifier);
    final active = ref.watch(sessionSupervisorProvider);
    void open(int id) => context.push(Routes.goalDetails(id));
    FocusSession? sessionOf(TodayItem item) =>
        active?.goalId == item.goal.id && active?.date == state.date
        ? active
        : null;
    // Display order only: the goal to do now (a running session's, else the
    // first unfinished one) leads, the rest follow, finished goals last.
    final pending = [
      for (final i in state.items)
        if (!i.isDone) i,
    ];
    final focal =
        pending.where((i) => sessionOf(i) != null).firstOrNull ??
        pending.firstOrNull;
    final rest = [
      for (final i in pending)
        if (i != focal) i,
      for (final i in state.items)
        if (i.isDone) i,
    ];
    Widget card(TodayItem item, {bool isFocal = false}) => GoalCard(
      item: item,
      focal: isFocal,
      canUndo: item.log?.canUndoOn(state.date) ?? false,
      session: sessionOf(item),
      onOpen: () => open(item.goal.id),
      onStart: () => startFocus(context, ref, item.goal.id),
      onMarkDone: () => markDoneWithUndo(context, vm, item.goal),
      onUndo: () => runWithFeedback(context, vm.undo(item.goal.id)),
    );

    return ListView(
      padding: EdgeInsets.fromLTRB(
        spacing.screen,
        spacing.sm,
        spacing.screen,
        spacing.xxxl * 2,
      ),
      children: [
        TodayHeader(state: state),
        if (state.nothingToday) ...[
          EmptyState(
            pose: KakuPose.asleep,
            title: l10n.todayNothingTitle,
            message: l10n.todayNothingMessage,
          ),
          NotTodayList(
            goals: state.notToday,
            today: state.date,
            onOpen: (goal) => open(goal.id),
          ),
        ],
        SizedBox(height: spacing.xl),
        if (state.allDone) ...[
          const AllDoneBanner(),
          SizedBox(height: spacing.xl),
        ],
        if (focal != null) ...[
          card(focal, isFocal: true),
          SizedBox(height: spacing.xl),
        ],
        for (final item in rest) card(item),
        const AddGoalRow(),
      ],
    );
  }
}
