import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import 'android_details.dart';
import 'notification_service.dart';

/// [NotificationService] on flutter_local_notifications. Android only for
/// now; other platforms do nothing.
final class LocalNotificationService implements NotificationService {
  LocalNotificationService({
    FlutterLocalNotificationsPlugin? plugin,
    this.backgroundHandler,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  /// Monochrome status-bar icon in android/app/src/main/res/drawable.
  static const String statusIcon = 'ic_stat_focus';

  /// Runs in a separate background isolate for actions that don't open the
  /// app, even when the app was killed. Must be a top-level function marked
  /// `@pragma('vm:entry-point')`.
  final DidReceiveBackgroundNotificationResponseCallback? backgroundHandler;

  final FlutterLocalNotificationsPlugin _plugin;
  final StreamController<NotificationTap> _taps = StreamController.broadcast();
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
          _taps.add((payload: response.payload, actionId: response.actionId)),
      onDidReceiveBackgroundNotificationResponse: backgroundHandler,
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
    await _ensureChannel(content.channel);
    final exact = await canScheduleExact();
    await _plugin.zonedSchedule(
      id: id,
      scheduledDate: tz.TZDateTime.from(at.toUtc(), tz.UTC),
      notificationDetails: NotificationDetails(
        android: androidDetails(content, statusIcon),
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
  Future<void> show(int id, NotificationContent content) async {
    if (!_supported) return;
    await init();
    await _ensureChannel(content.channel);
    await _plugin.show(
      id: id,
      title: content.title,
      body: content.body,
      notificationDetails: NotificationDetails(
        android: androidDetails(content, statusIcon),
      ),
      payload: content.payload,
    );
  }

  /// Creating an existing channel updates its name and description, which
  /// keeps them in the current app language.
  Future<void> _ensureChannel(NotificationChannelInfo channel) async =>
      _android?.createNotificationChannel(
        AndroidNotificationChannel(
          channel.id,
          channel.name,
          description: channel.description,
          importance: Importance.high,
        ),
      );

  @override
  Future<void> cancel(int id) async {
    if (!_supported) return;
    await init();
    await _plugin.cancel(id: id);
  }

  @override
  Future<List<NotificationInfo>> pending() async {
    if (!_supported) return const [];
    await init();
    final requests = await _plugin.pendingNotificationRequests();
    return [
      for (final r in requests)
        (id: r.id, title: r.title, body: r.body, payload: r.payload),
    ];
  }

  @override
  Future<List<NotificationInfo>> active() async {
    if (!_supported) return const [];
    await init();
    final shown = await _plugin.getActiveNotifications();
    return [
      for (final n in shown)
        if (n.id != null)
          (id: n.id!, title: n.title, body: n.body, payload: n.payload),
    ];
  }

  @override
  Future<NotificationTap?> launchTap() async {
    if (!_supported) return null;
    await init();
    final details = await _plugin.getNotificationAppLaunchDetails();
    if (details == null || !details.didNotificationLaunchApp) return null;
    final response = details.notificationResponse;
    if (response == null) return null;
    return (payload: response.payload, actionId: response.actionId);
  }

  @override
  Stream<NotificationTap> get taps => _taps.stream;
}
