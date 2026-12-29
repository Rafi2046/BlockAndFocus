import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'core/error/error_reporter.dart';
import 'core/error/fatal_error_view.dart';
import 'core/licenses.dart';
import 'core/notifications/local_notification_service.dart';
import 'core/notifications/notification_providers.dart';
import 'core/settings/settings_repository.dart';
import 'features/reminders/data/background_entry.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  const reporter = ErrorReporter();
  reporter.install();
  if (kReleaseMode) {
    ErrorWidget.builder = (details) => const FatalErrorView();
  }
  registerFontLicenses();

  final prefs = await SettingsRepository.open();

  runApp(
    ProviderScope(
      observers: const [ProviderErrorLogger(reporter)],
      retry: noAutomaticRetry,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        errorReporterProvider.overrideWithValue(reporter),
        notificationServiceProvider.overrideWithValue(
          LocalNotificationService(backgroundHandler: reminderActionEntry),
        ),
      ],
      child: const GoalApp(),
    ),
  );
}
