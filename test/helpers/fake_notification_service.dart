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
  String? pendingLaunchPayload;

  /// Pending notifications by id.
  final Map<int, (DateTime at, NotificationContent content)> scheduled = {};

  /// Every schedule call in order, including replacements.
  final List<(int id, DateTime at, NotificationContent content)> history = [];
  final StreamController<String?> _taps = StreamController.broadcast();

  void tap(String? payload) => _taps.add(payload);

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
  Future<void> cancel(int id) async => scheduled.remove(id);

  @override
  Future<String?> launchPayload() async {
    final payload = pendingLaunchPayload;
    pendingLaunchPayload = null;
    return payload;
  }

  @override
  Stream<String?> get taps => _taps.stream;
}
