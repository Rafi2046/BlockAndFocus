import '../data/models/task_model.dart';

/// Schedules and tears down the work that has to keep running while the app is
/// backgrounded: session countdowns, reminders, and re-arming the blocker.
///
/// Pick a driver before filling these in — `workmanager` for periodic work or
/// `flutter_background_service` for a long-running foreground service — and
/// remember the callback entry point must be a top-level function annotated
/// with `@pragma('vm:entry-point')`.
class BackgroundService {
  BackgroundService._();

  static final BackgroundService instance = BackgroundService._();

  /// Call once from `main()` before `runApp`.
  Future<void> init() async {
    throw UnimplementedError();
  }

  Future<void> scheduleTaskReminder(TaskModel task) async {
    throw UnimplementedError();
  }

  Future<void> startFocusSession({required Duration duration}) async {
    throw UnimplementedError();
  }

  Future<void> cancelFocusSession() async {
    throw UnimplementedError();
  }
}
