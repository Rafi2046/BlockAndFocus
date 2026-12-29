import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';

/// Pause or resume (the signal-yellow action), and end. Ending asks first.
/// Side by side when they fit; stacked at large text sizes.
class FocusControls extends StatelessWidget {
  const FocusControls({
    super.key,
    required this.isPaused,
    required this.onPause,
    required this.onResume,
    required this.onEnd,
  });

  final bool isPaused;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    return OverflowBar(
      spacing: spacing.md,
      overflowSpacing: spacing.sm,
      overflowAlignment: OverflowBarAlignment.start,
      children: [
        if (isPaused)
          AppButton(
            label: l10n.focusResume,
            icon: Icons.play_arrow_sharp,
            variant: AppButtonVariant.signal,
            onPressed: onResume,
          )
        else
          AppButton(
            label: l10n.focusPause,
            icon: Icons.pause_sharp,
            variant: AppButtonVariant.signal,
            onPressed: onPause,
          ),
        AppButton(
          label: l10n.focusEnd,
          icon: Icons.stop_sharp,
          variant: AppButtonVariant.secondary,
          onPressed: onEnd,
        ),
      ],
    );
  }
}
