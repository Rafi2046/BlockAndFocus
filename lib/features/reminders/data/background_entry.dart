import 'dart:ui';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/external_writes.dart';
import '../../../core/notifications/local_notification_service.dart';
import '../../../core/time/clock.dart';
import 'reminder_actions.dart';
import 'reminder_engine.dart';

/// Entry point for "১৫ মিনিট পরে" and "আজ আর না". The plugin starts a separate
/// Flutter engine for it, also when the app was killed, so this opens its
/// own database connection (WAL + busy timeout; see AppDatabase.device),
/// writes one row, re-plans, and pings the open app, if any, to refresh.
@pragma('vm:entry-point')
Future<void> reminderActionEntry(NotificationResponse response) async {
  DartPluginRegistrant.ensureInitialized();
  final db = AppDatabase.device();
  try {
    final service = LocalNotificationService(
      backgroundHandler: reminderActionEntry,
    );
    final engine = ReminderEngine(
      db: db,
      service: service,
      clock: const SystemClock(),
    );
    await ReminderActions(
      engine: engine,
      clock: const SystemClock(),
      source: 'background',
    ).handle((payload: response.payload, actionId: response.actionId));
  } finally {
    await db.close();
    ExternalWriteWatcher.ping();
  }
}
