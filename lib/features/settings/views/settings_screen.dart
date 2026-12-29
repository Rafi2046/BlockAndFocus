import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme_context.dart';
import '../../reminders/widgets/reminder_settings_section.dart';
import '../widgets/language_selector.dart';
import '../widgets/precise_alerts_tile.dart';
import '../widgets/settings_section.dart';
import '../widgets/theme_selector.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: EdgeInsets.all(context.spacing.screen),
        children: [
          SettingsSection(
            title: l10n.settingsTheme,
            child: const ThemeSelector(),
          ),
          SettingsSection(
            title: l10n.settingsLanguage,
            child: const LanguageSelector(),
          ),
          SettingsSection(
            title: l10n.settingsReminders,
            child: const ReminderSettingsSection(),
          ),
          const PreciseAlertsTile(),
          if (kDebugMode)
            ListTile(
              leading: const Icon(Icons.widgets_outlined),
              title: Text(l10n.settingsOpenGallery),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(Routes.gallery),
            ),
          if (kDebugMode)
            ListTile(
              leading: const Icon(Icons.bug_report_outlined),
              // Debug builds only; not localized on purpose.
              title: const Text('Reminders (debug)'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push(Routes.debugReminders),
            ),
        ],
      ),
    );
  }
}
