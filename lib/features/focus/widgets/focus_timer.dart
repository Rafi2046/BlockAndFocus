import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/time/clock.dart';
import '../../../core/widgets/kaku/kaku.dart';
import '../../../core/widgets/kaku/kaku_wire.dart';
import '../../../core/widgets/time_display.dart';
import '../domain/focus_session.dart';
import '../view_models/session_supervisor.dart';

/// The focal point of the focus screen: the time left in huge digits, then
/// Kaku walking the wire as the session fills, and Kaku's line. Redraws
/// once a second; the time itself comes from the saved session.
class FocusTimer extends ConsumerWidget {
  const FocusTimer({super.key, required this.session});

  final FocusSession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now =
        ref.watch(focusTickProvider).value ??
        ref.watch(clockProvider).now().toUtc();
    final colors = context.colors;
    final spacing = context.spacing;
    final paused = session.isPaused;
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: TimeDisplay(
            seconds: session.remainingAt(now),
            style: context.textStyles.numeral.copyWith(
              color: paused ? colors.textMuted : colors.textPrimary,
            ),
          ),
        ),
        if (paused)
          Text(
            l10n.focusPaused,
            style: context.textTheme.titleMedium?.copyWith(
              color: colors.textMuted,
            ),
          ),
        SizedBox(height: spacing.xxl),
        KakuWire(
          value: session.progressAt(now),
          pose: paused ? KakuPose.asleep : KakuPose.watching,
        ),
        SizedBox(height: spacing.md),
        Text(
          paused ? l10n.kakuPaused : l10n.kakuFocus,
          style: context.textStyles.kaku.copyWith(color: colors.textMuted),
        ),
      ],
    );
  }
}
