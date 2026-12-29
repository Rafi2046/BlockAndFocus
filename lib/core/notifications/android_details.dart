import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'notification_service.dart';

/// Android presentation of [content].
AndroidNotificationDetails androidDetails(
  NotificationContent content,
  String statusIcon,
) {
  final channel = content.channel;
  final largeIcon = content.largeIcon;
  return AndroidNotificationDetails(
    channel.id,
    channel.name,
    channelDescription: channel.description,
    importance: Importance.high,
    priority: Priority.high,
    icon: statusIcon,
    largeIcon: largeIcon == null
        ? null
        : DrawableResourceAndroidBitmap(largeIcon),
    category: content.actions.isEmpty
        ? AndroidNotificationCategory.alarm
        : AndroidNotificationCategory.reminder,
    timeoutAfter: content.timeoutAfter?.inMilliseconds,
    styleInformation: BigTextStyleInformation(content.body),
    actions: [
      for (final action in content.actions)
        AndroidNotificationAction(
          action.id,
          action.label,
          showsUserInterface: action.opensApp,
          cancelNotification: true,
        ),
    ],
  );
}
