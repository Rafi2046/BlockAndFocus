import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'local_notification_service.dart';
import 'notification_service.dart';

/// Overridden in main (with the background action handler) and with a fake
/// in tests.
final notificationServiceProvider = Provider<NotificationService>(
  (ref) => LocalNotificationService(),
);

/// The tap that launched the app, read once and shared by every feature.
final launchTapProvider = FutureProvider<NotificationTap?>(
  (ref) => ref.watch(notificationServiceProvider).launchTap(),
);

/// Fixed notification ids. Reminders use `ReminderIds` (10000 and up).
abstract final class NotificationIds {
  static const int focusTimer = 1;
  static const int reminderTest = 2;
}
