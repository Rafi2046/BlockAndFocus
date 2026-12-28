import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_context.dart';
import '../../../core/time/clock.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../focus/domain/focus_session.dart';
import '../../focus/view_models/session_supervisor.dart';
import '../view_models/today_state.dart';

/// The card's ring: full when done, otherwise saved time plus any running
/// session's time, which redraws once a second.
class GoalProgressRing extends ConsumerWidget {
  const GoalProgressRing({super.key, required this.item, this.session});

  final TodayItem item;

  /// This goal's active session for today, if any.
  final FocusSession? session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final spacing = context.spacing;
    final tone = context.accents.of(item.goal.color.name);
    final log = item.log;
    var value = item.isDone ? 1.0 : log?.progress ?? 0;
    final live = session;
    if (!item.isDone && log != null && live != null) {
      final now = live.isRunning
          ? ref.watch(focusTickProvider).value ??
                ref.watch(clockProvider).now().toUtc()
          : ref.watch(clockProvider).now().toUtc();
      value = (log.completedSeconds + live.elapsedAt(now)) / log.targetSeconds;
    }
    return ProgressRing(
      value: value,
      size: spacing.xxxl,
      strokeWidth: spacing.xs + 1,
      color: item.isDone ? colors.success : tone.ink,
      child: item.isDone
          ? Icon(Icons.check_rounded, color: colors.success)
          : null,
    );
  }
}
