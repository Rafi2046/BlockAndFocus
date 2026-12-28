import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/time/clock.dart';
import '../../../core/widgets/time_display.dart';
import '../../goals/data/goal_repository.dart';
import '../../goals/domain/goal.dart';
import '../view_models/session_supervisor.dart';

/// The active session's goal, for the mini bar.
final _activeGoalProvider = StreamProvider.autoDispose<Goal?>((ref) {
  final goalId = ref.watch(sessionSupervisorProvider.select((s) => s?.goalId));
  if (goalId == null) return Stream.value(null);
  return ref.watch(goalRepositoryProvider).watchGoal(goalId);
});

/// A slim bar above the bottom navigation while a session is active:
/// goal, time left, pause/resume. Tapping it opens the focus view.
class MiniSessionBar extends ConsumerWidget {
  const MiniSessionBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionSupervisorProvider);
    if (session == null) return const SizedBox.shrink();
    final title = ref.watch(_activeGoalProvider).value?.title ?? '';
    final now =
        ref.watch(focusTickProvider).value ??
        ref.watch(clockProvider).now().toUtc();
    final l10n = context.l10n;
    final colors = context.colors;
    final spacing = context.spacing;

    return Material(
      color: colors.surfaceMuted,
      child: InkWell(
        onTap: () => context.push(Routes.focus(session.id)),
        child: Semantics(
          button: true,
          label: l10n.miniBarOpen(title),
          child: Padding(
            padding: EdgeInsets.only(left: spacing.lg),
            child: Row(
              children: [
                Icon(Icons.timelapse_rounded, color: colors.primary),
                SizedBox(width: spacing.md),
                Expanded(
                  child: Text(
                    title,
                    style: context.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (session.isPaused)
                  Text(l10n.focusPaused, style: context.textTheme.labelLarge)
                else
                  TimeDisplay(
                    seconds: session.remainingAt(now),
                    style: context.textStyles.numeralSmall,
                  ),
                IconButton(
                  tooltip: session.isPaused
                      ? l10n.focusResume
                      : l10n.focusPause,
                  icon: Icon(
                    session.isPaused
                        ? Icons.play_arrow_rounded
                        : Icons.pause_rounded,
                  ),
                  onPressed: () => ref
                      .read(sessionSupervisorProvider.notifier)
                      .togglePause(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
