import 'dart:ui' show Locale;

import 'package:goal_app/core/l10n/l10n.dart';
import 'package:goal_app/features/reminders/data/reminder_engine.dart';
import 'package:goal_app/features/reminders/data/reminder_payload.dart';
import 'package:goal_app/features/reminders/domain/planned_reminder.dart';

import '../../helpers/db_harness.dart';
import '../../helpers/fake_notification_service.dart';

/// An engine over the harness database and a fake plugin, in English.
ReminderEngine engineFor(
  DbHarness h,
  FakeNotificationService service, {
  Future<void> Function(int round)? beforeWrites,
}) => ReminderEngine(
  db: h.db,
  service: service,
  clock: h.clock,
  l10nFor: (_) => lookupAppLocalizations(const Locale('en')),
  beforeWrites: beforeWrites,
);

/// Scheduled reminders, by time.
List<(DateTime, int?)> scheduledReminders(FakeNotificationService s) {
  final list = [
    for (final MapEntry(key: id, value: (at, content)) in s.scheduled.entries)
      if (ReminderIds.isReminder(id))
        (at, ReminderPayload.goalId(content.payload)),
  ]..sort((a, b) => a.$1.compareTo(b.$1));
  return list;
}

/// Lead goal ids of every scheduled reminder.
Set<int?> leads(FakeNotificationService s) =>
    scheduledReminders(s).map((r) => r.$2).toSet();
