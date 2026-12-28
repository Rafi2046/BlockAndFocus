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

@immutable
final class NotificationContent {
  const NotificationContent({
    required this.channel,
    required this.title,
    required this.body,
    this.payload,
  });

  final NotificationChannelInfo channel;
  final String title;
  final String body;

  /// Returned when the user taps the notification.
  final String? payload;
}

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

  Future<void> cancel(int id);

  /// The payload of the notification that launched the app, if any. Read
  /// once at startup.
  Future<String?> launchPayload();

  /// Payloads of notifications tapped while the app is running.
  Stream<String?> get taps;
}
