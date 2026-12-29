import '../../../core/notifications/notification_service.dart';
import '../domain/planned_reminder.dart';

typedef ApplyStats = ({int scheduled, int cancelled, int unchanged});

/// Brings the plugin's pending reminders in line with the plan, touching
/// only what differs. Diffs against the plugin's own pending list, which is
/// the only truth that matters; reminder ids are stable per minute.
final class ReminderApplier {
  const ReminderApplier(this._service);

  final NotificationService _service;

  Future<ApplyStats> apply(
    Map<int, (DateTime at, NotificationContent content)> desired, {
    Future<void> Function()? beforeWrites,
    bool force = false,
  }) async {
    final pending = {
      for (final p in await _service.pending())
        if (ReminderIds.isReminder(p.id)) p.id: p,
    };
    await beforeWrites?.call();
    var cancelled = 0;
    for (final id in pending.keys) {
      if (desired.containsKey(id)) continue;
      await _service.cancel(id);
      cancelled++;
    }
    var scheduled = 0;
    for (final MapEntry(key: id, value: (at, content)) in desired.entries) {
      final current = pending[id];
      if (!force &&
          current != null &&
          current.title == content.title &&
          current.body == content.body &&
          current.payload == content.payload) {
        continue;
      }
      await _service.scheduleAt(id, at, content);
      scheduled++;
    }
    return (
      scheduled: scheduled,
      cancelled: cancelled,
      unchanged: desired.length - scheduled,
    );
  }
}
