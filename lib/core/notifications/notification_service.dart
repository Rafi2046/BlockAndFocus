import 'package:flutter/foundation.dart';

/// An Android notification channel. Name and description are shown in the
/// system settings, so callers pass localized text.
@immutable
final class NotificationChannelInfo {
  const NotificationChannelInfo({
    required this.id,
    required this.name,
    required this.description,
  });

  final String id;
  final String name;
  final String description;
}

/// A button on a notification.
@immutable
final class NotificationAction {
  const NotificationAction({
    required this.id,
    required this.label,
    required this.opensApp,
  });

  final String id;
  final String label;

  /// True: the app comes to the front and gets the tap on [taps]. False:
  /// the app stays where it is and the tap goes to the background handler,
  /// even when the app was killed.
  final bool opensApp;
}

@immutable
final class NotificationContent {
  const NotificationContent({
    required this.channel,
    required this.title,
    required this.body,
    this.payload,
    this.actions = const [],
    this.largeIcon,
    this.timeoutAfter,
  });

  final NotificationChannelInfo channel;
  final String title;
  final String body;

  /// Returned when the user taps the notification or one of its actions.
  final String? payload;
  final List<NotificationAction> actions;

  /// An Android drawable resource name, shown beside the text.
  final String? largeIcon;

  /// Removed from the tray after this long, if still there.
  final Duration? timeoutAfter;
}

/// A tap on a notification ([actionId] null) or on one of its actions.
typedef NotificationTap = ({String? payload, String? actionId});

/// A notification that is scheduled or showing.
typedef NotificationInfo = ({
  int id,
  String? title,
  String? body,
  String? payload,
});

/// Local notifications, shared by the focus timer and (later) reminders.
abstract interface class NotificationService {
  /// Prepares the plugin. Safe to call more than once.
  Future<void> init();

  /// Whether the app may post notifications now.
  Future<bool> areEnabled();

  /// Shows the system prompt where needed. Completes with the result; true
  /// on Android versions without a runtime permission.
  Future<bool> requestPermission();

  /// Whether the user could allow exact alerts that are not allowed yet:
  /// true only where exact alarms need the user's permission.
  Future<bool> canAllowExact();

  /// Whether alerts can fire at an exact time. When false, alerts are
  /// scheduled inexactly and may arrive a few minutes late.
  Future<bool> canScheduleExact();

  /// Opens the system page where the user can allow exact alarms.
  Future<void> openExactAlarmSettings();

  /// Shows [content] at [at] (any time zone; stored as an instant). Replaces
  /// any pending notification with the same [id].
  Future<void> scheduleAt(int id, DateTime at, NotificationContent content);

  /// Shows [content] now.
  Future<void> show(int id, NotificationContent content);

  /// Cancels a scheduled notification and removes it from the tray.
  Future<void> cancel(int id);

  /// Notifications scheduled and not yet shown.
  Future<List<NotificationInfo>> pending();

  /// Notifications in the tray now.
  Future<List<NotificationInfo>> active();

  /// The tap that launched the app, if any. Read once at startup.
  Future<NotificationTap?> launchTap();

  /// Taps on notifications, or on actions that open the app, while the app
  /// is running.
  Stream<NotificationTap> get taps;
}
