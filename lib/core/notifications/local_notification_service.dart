import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'notification_service.dart';

/// [NotificationService] on flutter_local_notifications. Android only for
/// now; other platforms do nothing.
final class LocalNotificationService implements NotificationService {
  LocalNotificationService([FlutterLocalNotificationsPlugin? plugin])
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  /// Monochrome status-bar icon in android/app/src/main/res/drawable.
  static const String statusIcon = 'ic_stat_focus';

  final FlutterLocalNotificationsPlugin _plugin;
  final StreamController<String?> _taps = StreamController.broadcast();
  Future<void>? _ready;

  AndroidFlutterLocalNotificationsPlugin? get _android => _plugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >();

  bool get _supported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<void> init() => _ready ??= _init();

  Future<void> _init() async {
    if (!_supported) return;
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings(statusIcon),
      ),
      onDidReceiveNotificationResponse: (response) =>
          _taps.add(response.payload),
    );
  }

  @override
  Future<bool> areEnabled() async {
    if (!_supported) return false;
    await init();
    return await _android?.areNotificationsEnabled() ?? false;
  }

  @override
  Future<bool> requestPermission() async {
    if (!_supported) return false;
    await init();
    return await _android?.requestNotificationsPermission() ?? false;
  }

  @override
  Future<bool> canScheduleExact() async {
    if (!_supported) return false;
    await init();
    return await _android?.canScheduleExactNotifications() ?? false;
  }

  @override
  Future<bool> canAllowExact() async => _supported && !await canScheduleExact();

  @override
  Future<void> openExactAlarmSettings() async {
    if (!_supported) return;
    await init();
    await _android?.requestExactAlarmsPermission();
  }

  @override
  Future<void> scheduleAt(
    int id,
    DateTime at,
    NotificationContent content,
  ) async {
    if (!_supported) return;
    await init();
    final channel = content.channel;
    // Creating an existing channel updates its name and description, which
    // keeps them in the current app language.
    await _android?.createNotificationChannel(
      AndroidNotificationChannel(
        channel.id,
        channel.name,
        description: channel.description,
        importance: Importance.high,
      ),
    );
    final exact = await canScheduleExact();
    await _plugin.zonedSchedule(
      id: id,
      scheduledDate: tz.TZDateTime.from(at.toUtc(), tz.UTC),
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          channel.id,
          channel.name,
          channelDescription: channel.description,
          importance: Importance.high,
          priority: Priority.high,
          icon: statusIcon,
          category: AndroidNotificationCategory.alarm,
        ),
      ),
      androidScheduleMode: exact
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
      title: content.title,
      body: content.body,
      payload: content.payload,
    );
  }

  @override
  Future<void> cancel(int id) async {
    if (!_supported) return;
    await init();
    await _plugin.cancel(id: id);
  }

  @override
  Future<String?> launchPayload() async {
    if (!_supported) return null;
    await init();
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details == null || !details.didNotificationLaunchApp) return null;
    return details.notificationResponse?.payload;
  }

  @override
  Stream<String?> get taps => _taps.stream;
}
