import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/time/clock.dart';
import '../../../core/widgets/progress_ring.dart';
import '../../../core/widgets/time_display.dart';
import '../domain/focus_session.dart';
import '../view_models/session_supervisor.dart';

/// The large ring with the remaining time inside. Redraws once a second;
/// the time itself comes from the saved session.
class FocusTimerRing extends ConsumerWidget {
  const FocusTimerRing({super.key, required this.session, required this.size});

  final FocusSession session;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now =
        ref.watch(focusTickProvider).value ??
        ref.watch(clockProvider).now().toUtc();
    final colors = context.colors;
    return ProgressRing(
      value: session.progressAt(now),
      size: size,
      strokeWidth: size / 18,
      color: session.isPaused ? colors.textMuted : colors.primary,
      child: Padding(
        padding: EdgeInsets.all(size / 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(child: TimeDisplay(seconds: session.remainingAt(now))),
            if (session.isPaused)
              Text(
                context.l10n.focusPaused,
                style: context.textTheme.titleMedium?.copyWith(
                  color: colors.textMuted,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
