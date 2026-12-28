import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';

/// Tells the user a setting applied but couldn't be saved.
void showSaveFailedSnackBar(BuildContext context) {
  ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(context.l10n.settingsSaveFailed)));
}
