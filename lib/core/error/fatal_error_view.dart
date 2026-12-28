import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/app_spacing.dart';

/// Replaces Flutter's red error box in release builds. It may render outside
/// the app's theme or localizations, so every lookup has a fallback.
class FatalErrorView extends StatelessWidget {
  const FatalErrorView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n =
        Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        lookupAppLocalizations(const Locale('en'));
    final theme = Theme.of(context);
    final spacing = theme.extension<AppSpacing>() ?? AppSpacing.standard;
    return Material(
      color: theme.colorScheme.surface,
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(spacing.xl),
          child: Text(
            l10n.fatalErrorMessage,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge,
          ),
        ),
      ),
    );
  }
}
