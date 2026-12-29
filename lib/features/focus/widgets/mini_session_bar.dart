import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/time/clock.dart';
import '../../../core/widgets/time_display.dart';
import '../../goals/data/goal_repository.dart';
import '../../goals/domain/goal.dart';
import '../domain/focus_session.dart';
import '../view_models/session_supervisor.dart';

/// The active session's goal, for the mini bar.
final _activeGoalProvider = StreamProvider.autoDispose<Goal?>((ref) {
  final goalId = ref.watch(sessionSupervisorProvider.select((s) => s?.goalId));
  if (goalId == null) return Stream.value(null);
  return ref.watch(goalRepositoryProvider).watchGoal(goalId);
});

/// A slim soot bar above the bottom navigation while a session is active,
/// in the focus screen's dark theme: goal, time left, pause/resume. Tapping
/// it opens the focus view.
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
    return Theme(
      data: AppTheme.dark,
      child: _Bar(
        session: session,
        title: title,
        now: now,
        onOpen: () => context.push(Routes.focus(session.id)),
        onToggle: () =>
            ref.read(sessionSupervisorProvider.notifier).togglePause(),
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.session,
    required this.title,
    required this.now,
    required this.onOpen,
    required this.onToggle,
  });

  final FocusSession session;
  final String title;
  final DateTime now;
  final VoidCallback onOpen;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final spacing = context.spacing;
    return Material(
      color: colors.surface,
      child: InkWell(
        onTap: onOpen,
        child: Semantics(
          button: true,
          label: l10n.miniBarOpen(title),
          child: Padding(
            padding: EdgeInsets.only(left: spacing.lg),
            child: Row(
              children: [
                Icon(Icons.timelapse_sharp, color: colors.primary),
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
                    style: context.textStyles.numeralSmall.copyWith(
                      color: colors.primary,
                    ),
                  ),
                IconButton(
                  tooltip: session.isPaused
                      ? l10n.focusResume
                      : l10n.focusPause,
                  icon: Icon(
                    session.isPaused
                        ? Icons.play_arrow_sharp
                        : Icons.pause_sharp,
                  ),
                  onPressed: onToggle,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
