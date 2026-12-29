import 'package:material_ui/material_ui.dart';

import '../error/failure.dart';
import '../l10n/failure_messages.dart';
import '../l10n/l10n.dart';
import '../theme/theme_context.dart';
import 'app_button.dart';
import 'state_layout.dart';

/// Shown when a screen failed to load. Explains in plain words and offers a
/// retry; never shows raw error text.
class ErrorState extends StatelessWidget {
  const ErrorState({super.key, required this.failure, this.onRetry});

  final Failure failure;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final retry = onRetry;
    return StateLayout(
      art: Icon(Icons.error_outline_sharp, color: context.colors.dangerInk),
      title: l10n.errorTitle,
      message: failure.message(l10n),
      liveRegion: true,
      action: retry == null
          ? null
          : AppButton(
              label: l10n.actionRetry,
              icon: Icons.refresh_sharp,
              variant: AppButtonVariant.secondary,
              onPressed: retry,
            ),
    );
  }
}
