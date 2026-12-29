/// What a reminder notification carries back when tapped:
/// `reminder:<leadGoalId>:<timeoutMinutes>`. The timeout is included so a
/// changed tray timeout counts as a change when diffing.
abstract final class ReminderPayload {
  static const String prefix = 'reminder:';
  static const String test = 'reminder:test';

  static const String start = 'start';
  static const String snooze = 'snooze';
  static const String mute = 'mute';

  static String encode(int goalId, Duration? timeout) =>
      '$prefix$goalId:${timeout?.inMinutes ?? 0}';

  /// The lead goal's id, or null for anything that isn't a reminder.
  static int? goalId(String? payload) {
    if (payload == null || !payload.startsWith(prefix)) return null;
    final parts = payload.substring(prefix.length).split(':');
    return int.tryParse(parts.first);
  }

  static bool isReminder(String? payload) =>
      payload != null && payload.startsWith(prefix);
}
