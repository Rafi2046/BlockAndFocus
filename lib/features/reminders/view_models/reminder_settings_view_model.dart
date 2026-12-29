import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_locale_provider.dart';
import '../../../core/notifications/notification_providers.dart';
import '../data/reminder_engine.dart';
import '../data/reminder_renderer.dart';
import '../domain/quiet_hours.dart';
import '../domain/reminder_snapshot.dart';
import 'reminder_providers.dart';

/// The reminder settings as stored (master switch, quiet hours, snooze).
final reminderSettingsProvider = StreamProvider<ReminderSettings>(
  (ref) => ref
      .watch(reminderStoreProvider)
      .watchState()
      .map(
        (row) => ReminderSettings(
          masterEnabled: row.masterEnabled,
          quietHours: QuietHours(start: row.quietStart, end: row.quietEnd),
          snoozedUntil: row.snoozedUntil?.toUtc(),
          fastIntervals: row.fastIntervals,
          localeTag: row.localeTag,
        ),
      ),
);

/// Changes to reminder settings. The coordinator re-plans after each.
final class ReminderSettingsActions {
  const ReminderSettingsActions(this._ref);

  final Ref _ref;

  Future<void> setMaster(bool enabled) =>
      _ref.read(reminderStoreProvider).setMaster(enabled);

  /// Returns false (and saves nothing) when start equals end.
  Future<bool> setQuietHours(QuietHours quiet) async {
    if (quiet.start == quiet.end) return false;
    await _ref.read(reminderStoreProvider).setQuietHours(quiet);
    return true;
  }

  Future<void> sendTest() async {
    final renderer = ReminderRenderer(
      _ref.read(appL10nProvider),
      withLargeIcon: kakuLargeIcons,
    );
    await _ref
        .read(notificationServiceProvider)
        .show(NotificationIds.reminderTest, renderer.test());
  }
}

final reminderSettingsActionsProvider = Provider<ReminderSettingsActions>(
  ReminderSettingsActions.new,
);
