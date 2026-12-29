import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/notification_service.dart';
import '../domain/planned_reminder.dart';
import 'reminder_payload.dart';

/// Turns a planned reminder into notification text in the app's language.
final class ReminderRenderer {
  const ReminderRenderer(this.l10n, {this.withLargeIcon = false});

  final AppLocalizations l10n;

  /// Kaku's pose beside the text (Android drawables `kaku_*`).
  final bool withLargeIcon;

  static const String channelId = 'kaku_reminders';

  /// At most this many other goals are named; the rest are counted.
  static const int maxNamed = 3;

  NotificationChannelInfo get channel => NotificationChannelInfo(
    id: channelId,
    name: l10n.reminderChannelName,
    description: l10n.reminderChannelDescription,
  );

  List<NotificationAction> get actions => [
    NotificationAction(
      id: ReminderPayload.start,
      label: l10n.reminderActionStart,
      opensApp: true,
    ),
    NotificationAction(
      id: ReminderPayload.snooze,
      label: l10n.reminderActionSnooze,
      opensApp: false,
    ),
    NotificationAction(
      id: ReminderPayload.mute,
      label: l10n.reminderActionMute,
      opensApp: false,
    ),
  ];

  NotificationContent render(
    PlannedReminder reminder,
    Map<int, String> titles, {
    Duration? timeout,
  }) {
    final goal = titles[reminder.leadGoalId] ?? '';
    final body = reminder.tone == ReminderTone.paused
        ? l10n.reminderBodyPaused(goal, reminder.minutesLeft)
        : l10n.reminderBody(goal, reminder.minutesLeft);
    final others = [for (final id in reminder.otherGoalIds) ?titles[id]];
    return NotificationContent(
      channel: channel,
      title: title(reminder, goal),
      body: others.isEmpty
          ? body
          : '$body\n${l10n.reminderOthers(_names(others))}',
      payload: ReminderPayload.encode(reminder.leadGoalId, timeout),
      actions: actions,
      largeIcon: withLargeIcon ? largeIconFor(reminder.tone) : null,
      timeoutAfter: timeout,
    );
  }

  /// Kaku's line. Until the lines in docs/copy/kaku-reminder-lines.md are
  /// approved, every tone uses one placeholder title.
  String title(PlannedReminder reminder, String goal) =>
      l10n.reminderInterimTitle(goal);

  NotificationContent test() => NotificationContent(
    channel: channel,
    title: l10n.reminderTestTitle,
    body: l10n.reminderTestBody,
    payload: ReminderPayload.test,
    actions: actions,
    largeIcon: withLargeIcon ? largeIconFor(ReminderTone.friendly) : null,
  );

  String _names(List<String> names) {
    if (names.length <= maxNamed) return names.join(', ');
    return '${names.take(maxNamed).join(', ')} +${names.length - maxNamed}';
  }

  static String largeIconFor(ReminderTone tone) => switch (tone) {
    ReminderTone.friendly || ReminderTone.paused => 'kaku_watching',
    ReminderTone.impatient || ReminderTone.dramatic => 'kaku_shouting',
    ReminderTone.sulking => 'kaku_sulking',
    ReminderTone.finalCall || ReminderTone.away => 'kaku_asleep',
  };
}
