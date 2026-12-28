import 'package:material_ui/material_ui.dart';

import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

/// Delegates for the app. Deliberately not
/// `AppLocalizations.localizationsDelegates`: that generated list uses the
/// deprecated flutter_localizations Material delegates. These come from
/// material_ui instead.
const List<LocalizationsDelegate<Object?>> appLocalizationsDelegates = [
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
