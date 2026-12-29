import '../../../core/notifications/notification_service.dart';
import '../../../core/time/clock.dart';
import '../domain/zone_rules.dart';
import 'reminder_engine.dart';
import 'reminder_payload.dart';

/// What the snooze and mute buttons do. Runs in the background isolate
/// (also when the app is killed), so it touches only the database and the
/// plugin, never the UI. Each write is idempotent: a double tap is harmless.
final class ReminderActions {
  ReminderActions({
    required this._engine,
    required this._clock,
    this._zone = const DeviceZone(),
    this.source = 'app',
  });

  /// Which isolate handled it, for the debug screen.
  final String source;

  final ReminderEngine _engine;
  final Clock _clock;
  final ZoneRules _zone;

  /// Snooze length; one minute with debug fast intervals.
  static Duration snoozeFor({required bool fast}) =>
      Duration(minutes: fast ? 1 : 15);

  /// Handles a no-UI action. Returns whether it was one of ours.
  Future<bool> handle(NotificationTap tap) async {
    // The test reminder from Settings names no goal and must not snooze the
    // real stream.
    if (!ReminderPayload.isReminder(tap.payload) ||
        tap.payload == ReminderPayload.test) {
      return false;
    }
    final store = _engine.store;
    final now = _clock.now();
    switch (tap.actionId) {
      case ReminderPayload.snooze:
        final fast = (await store.state()).fastIntervals;
        await store.snooze(now.add(snoozeFor(fast: fast)));
      case ReminderPayload.mute:
        final goalId = ReminderPayload.goalId(tap.payload);
        if (goalId == null) return false;
        await store.mute(goalId, _zone.dateOf(now), now);
      default:
        return false;
    }
    await store.recordAction('${tap.actionId}@$source', now);
    await _engine.replan();
    return true;
  }
}
