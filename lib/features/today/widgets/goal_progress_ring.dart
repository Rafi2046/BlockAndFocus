import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/time/clock.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../focus/domain/focus_session.dart';
import '../../focus/view_models/session_supervisor.dart';
import '../view_models/today_state.dart';

/// Today's progress for [item]: 1 when done, otherwise saved time plus any
/// running session's time. Watching the tick redraws it once a second.
double watchGoalProgress(WidgetRef ref, TodayItem item, FocusSession? session) {
  final log = item.log;
  if (item.isDone) return 1;
  if (log == null) return 0;
  if (session == null) return log.progress;
  final now = session.isRunning
      ? ref.watch(focusTickProvider).value ??
            ref.watch(clockProvider).now().toUtc()
      : ref.watch(clockProvider).now().toUtc();
  return (log.completedSeconds + session.elapsedAt(now)) / log.targetSeconds;
}

/// A small ring for a quiet row with some progress.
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
    return ProgressRing(
      value: watchGoalProgress(ref, item, session),
      size: spacing.xxl,
      strokeWidth: spacing.xs,
      color: item.isDone ? colors.success : tone.ink,
    );
  }
}

/// A flat bar for the focal block: soot fill on a faint soot track.
class GoalProgressBar extends ConsumerWidget {
  const GoalProgressBar({super.key, required this.item, this.session});

  final TodayItem item;
  final FocusSession? session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ink = context.colors.onSignal;
    final value = watchGoalProgress(ref, item, session).clamp(0.0, 1.0);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final percent = NumberFormat.percentPattern(locale).format(value);
    return Semantics(
      label: context.l10n.progressLabel(percent),
      excludeSemantics: true,
      child: Container(
        height: context.spacing.xs + 2,
        color: ink.withValues(alpha: 0.18),
        alignment: AlignmentDirectional.centerStart,
        child: FractionallySizedBox(
          widthFactor: value,
          heightFactor: 1,
          child: ColoredBox(color: ink),
        ),
      ),
    );
  }
}
