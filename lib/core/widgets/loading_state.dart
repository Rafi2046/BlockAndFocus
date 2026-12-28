import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/theme_context.dart';

/// Shown while a screen loads. Announces "Loading" to screen readers.
class LoadingState extends StatelessWidget {
  const LoadingState({super.key, this.message});

  /// Optional visible text under the spinner.
  final String? message;

  @override
  Widget build(BuildContext context) {
    final text = message;
    return Semantics(
      label: text ?? context.l10n.loading,
      liveRegion: true,
      excludeSemantics: true,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            if (text != null) ...[
              SizedBox(height: context.spacing.lg),
              Text(text, style: context.textTheme.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}
