import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/kaku/kaku.dart';
import '../domain/focus_session.dart';
import '../view_models/focus_view_model.dart';

/// Shown once a session is over: Kaku proud when it reached its target,
/// still watching when it was ended early.
class FinishedFocusBody extends StatelessWidget {
  const FinishedFocusBody({
    super.key,
    required this.view,
    required this.onDone,
    this.celebration,
  });

  /// Kaku's width; also the size the celebration's sparks start from.
  static const double ringSize = 160;

  final FocusView view;
  final VoidCallback onDone;

  /// Decorates a completed session's Kaku (see CompletionCelebration).
  final Widget Function(Widget kaku)? celebration;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final completed = view.session.state == SessionState.completed;
    final kaku = Kaku(
      pose: completed ? KakuPose.proud : KakuPose.watching,
      size: ringSize,
      ledge: true,
    );
    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: completed && celebration != null ? celebration!(kaku) : kaku,
          ),
          SizedBox(height: spacing.xl),
          Semantics(
            header: true,
            liveRegion: true,
            child: Text(
              completed ? l10n.focusCompleteTitle : l10n.focusEndedTitle,
              style: context.textStyles.hero,
            ),
          ),
          SizedBox(height: spacing.sm),
          Text(
            completed ? l10n.focusCompleteBody : l10n.focusEndedBody,
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colors.textMuted,
            ),
          ),
          SizedBox(height: spacing.xxl),
          AppButton(
            label: l10n.focusDone,
            variant: completed
                ? AppButtonVariant.signal
                : AppButtonVariant.primary,
            onPressed: onDone,
            expand: true,
          ),
        ],
      ),
    );
  }
}
