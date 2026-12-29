import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/notifications/notification_providers.dart';
import '../../../core/time/clock.dart';
import '../data/reminder_engine.dart';
import '../data/reminder_store.dart';

/// The app's reminder engine. The background action isolate builds its own.
final reminderEngineProvider = Provider<ReminderEngine>(
  (ref) => ReminderEngine(
    db: ref.watch(appDatabaseProvider),
    service: ref.watch(notificationServiceProvider),
    clock: ref.watch(clockProvider),
  ),
);

final reminderStoreProvider = Provider<ReminderStore>(
  (ref) => ReminderStore(ref.watch(appDatabaseProvider)),
);

/// Whether the coordinator re-plans by itself. Off in most widget tests,
/// which have their own expectations about notifications and timers.
final reminderAutoPlanProvider = Provider<bool>((ref) => true);
