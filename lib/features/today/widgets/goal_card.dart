import 'package:material_ui/material_ui.dart';

import '../../focus/domain/focus_session.dart';
import '../view_models/today_state.dart';
import 'focal_goal.dart';
import 'goal_row.dart';

/// A goal scheduled today. The [focal] goal (the one to do now) is the loud
/// yellow block with Kaku perched on it; every other goal is a quiet row.
class GoalCard extends StatelessWidget {
  const GoalCard({
    super.key,
    required this.item,
    required this.canUndo,
    required this.onOpen,
    required this.onStart,
    required this.onMarkDone,
    required this.onUndo,
    this.focal = false,
    this.session,
  });

  final TodayItem item;
  final bool canUndo;
  final bool focal;

  /// This goal's active session for today, if any.
  final FocusSession? session;
  final VoidCallback onOpen;
  final VoidCallback onStart;
  final VoidCallback onMarkDone;
  final VoidCallback onUndo;

  @override
  Widget build(BuildContext context) {
    if (focal) {
      return FocalGoal(
        item: item,
        canUndo: canUndo,
        session: session,
        onOpen: onOpen,
        onStart: onStart,
        onMarkDone: onMarkDone,
        onUndo: onUndo,
      );
    }
    return GoalRow(
      item: item,
      canUndo: canUndo,
      session: session,
      onOpen: onOpen,
      onStart: onStart,
      onMarkDone: onMarkDone,
      onUndo: onUndo,
    );
  }
}
