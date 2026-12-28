import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';

/// Pause or resume, and end. Ending asks first.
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isPaused)
          AppButton(
            label: l10n.focusResume,
            icon: Icons.play_arrow_rounded,
            onPressed: onResume,
          )
        else
          AppButton(
            label: l10n.focusPause,
            icon: Icons.pause_rounded,
            onPressed: onPause,
          ),
        SizedBox(height: context.spacing.sm),
        AppButton(
          label: l10n.focusEnd,
          icon: Icons.stop_rounded,
          variant: AppButtonVariant.text,
          onPressed: onEnd,
        ),
      ],
    );
  }
}
