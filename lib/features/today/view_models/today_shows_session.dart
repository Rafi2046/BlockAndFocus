import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../focus/view_models/session_supervisor.dart';
import 'today_view_model.dart';

/// Whether Today's focal block is showing the active session: the session
/// is from today and its goal is still pending (then it leads, see
/// `TodayBody`). The mini session bar hides on Today while this holds,
/// so the session isn't shown twice.
final todayShowsSessionProvider = Provider<bool>((ref) {
  final session = ref.watch(sessionSupervisorProvider);
  if (session == null) return false;
  final today = ref.watch(todayViewModelProvider).value;
  if (today == null || today.date != session.date) return false;
  return today.items.any((i) => !i.isDone && i.goal.id == session.goalId);
});
