import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'local_notification_service.dart';
import 'notification_service.dart';

/// Overridden with a fake in tests.
final notificationServiceProvider = Provider<NotificationService>(
  (ref) => LocalNotificationService(),
);

/// Fixed notification ids. One focus alert exists at a time.
abstract final class NotificationIds {
  static const int focusTimer = 1;
}
