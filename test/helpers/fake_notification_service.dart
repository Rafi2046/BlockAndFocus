import 'dart:async';

import 'package:goal_app/core/notifications/notification_service.dart';

/// Records what would be scheduled, for assertions.
final class FakeNotificationService implements NotificationService {
  FakeNotificationService({
    this.enabled = false,
    this.grantOnRequest = true,
    this.exact = false,
  });

  bool enabled;
  bool grantOnRequest;
  bool exact;
  int permissionRequests = 0;
  int exactSettingsOpened = 0;
  NotificationTap? pendingLaunchTap;

  /// Pending notifications by id.
  final Map<int, (DateTime at, NotificationContent content)> scheduled = {};

  /// Notifications in the tray, by id.
  final Map<int, NotificationContent> shown = {};

  /// Every schedule call in order, including replacements.
  final List<(int id, DateTime at, NotificationContent content)> history = [];

  /// Every cancel call in order.
  final List<int> cancels = [];
  final StreamController<NotificationTap> _taps = StreamController.broadcast();

  /// Simulates a tap on the notification body.
  void tap(String? payload, {String? actionId}) =>
      _taps.add((payload: payload, actionId: actionId));

  /// Moves every scheduled notification due by [now] into the tray.
  void deliverDue(DateTime now) {
    final due = scheduled.entries.where((e) => !e.value.$1.isAfter(now));
    for (final entry in due.toList()) {
      shown[entry.key] = entry.value.$2;
      scheduled.remove(entry.key);
    }
  }

  @override
  Future<void> init() async {}

  @override
  Future<bool> areEnabled() async => enabled;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    enabled = grantOnRequest;
    return enabled;
  }

  @override
  Future<bool> canScheduleExact() async => exact;

  @override
  Future<bool> canAllowExact() async => !exact;

  @override
  Future<void> openExactAlarmSettings() async => exactSettingsOpened++;

  @override
  Future<void> scheduleAt(
    int id,
    DateTime at,
    NotificationContent content,
  ) async {
    scheduled[id] = (at.toUtc(), content);
    history.add((id, at.toUtc(), content));
  }

  @override
  Future<void> show(int id, NotificationContent content) async =>
      shown[id] = content;

  @override
  Future<void> cancel(int id) async {
    cancels.add(id);
    scheduled.remove(id);
    shown.remove(id);
  }

  @override
  Future<List<NotificationInfo>> pending() async => [
    for (final e in scheduled.entries) _info(e.key, e.value.$2),
  ];

  @override
  Future<List<NotificationInfo>> active() async => [
    for (final e in shown.entries) _info(e.key, e.value),
  ];

  static NotificationInfo _info(int id, NotificationContent c) =>
      (id: id, title: c.title, body: c.body, payload: c.payload);

  @override
  Future<NotificationTap?> launchTap() async {
    final tap = pendingLaunchTap;
    pendingLaunchTap = null;
    return tap;
  }

  @override
  Stream<NotificationTap> get taps => _taps.stream;
}
