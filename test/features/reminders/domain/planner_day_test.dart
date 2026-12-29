import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/features/goals/domain/reminder_intensity.dart';
import 'package:goal_app/features/goals/domain/weekday_set.dart';
import 'package:goal_app/features/reminders/domain/planned_reminder.dart';
import 'package:goal_app/features/reminders/domain/quiet_hours.dart';

import '../planner_fixtures.dart';

void main() {
  group('sample day: 3 goals, nothing done, planned at 06:30', () {
    final today = onDay(plan(snap(sampleGoals()), at('06:30')), day1);

    test('cadence follows the most insistent due goal', () {
      final t = times(today);
      expect(t.take(4), ['07:00', '09:00', '09:45', '10:30']);
      expect(t, containsAllInOrder(['16:30', '17:00', '17:10', '17:20']));
      expect(t.where((x) => x.compareTo('17:00') < 0), hasLength(12));
      expect(today.where((r) => !r.isFinal), hasLength(43));
    });

    test('ends with one final reminder 15 minutes before quiet hours', () {
      expect(today.last.isFinal, isTrue);
      expect(hm(today.last.at), '22:15');
      expect(hm(today[today.length - 2].at), '22:00');
      expect(today.where((r) => r.isFinal), hasLength(1));
      expect(today.last.otherGoalIds, unorderedEquals([1, 2]));
    });

    test('the lead is the most insistent due goal; others are mentioned', () {
      final first = today.first;
      expect(first.leadGoalId, 1);
      expect(first.otherGoalIds, isEmpty);
      final nine = today.firstWhere((r) => hm(r.at) == '09:00');
      expect(nine.leadGoalId, 2);
      expect(nine.otherGoalIds, [1]);
      final five = today.firstWhere((r) => hm(r.at) == '17:00');
      expect(five.leadGoalId, 3);
      expect(five.otherGoalIds, [2, 1]);
    });

    test('tone escalates with time since the lead first came due', () {
      ReminderTone toneAt(String t) =>
          today.firstWhere((r) => hm(r.at) == t).tone;
      expect(toneAt('09:45'), ReminderTone.friendly);
      expect(toneAt('10:30'), ReminderTone.impatient);
      expect(toneAt('12:00'), ReminderTone.dramatic);
      expect(toneAt('15:00'), ReminderTone.sulking);
      expect(toneAt('17:50'), ReminderTone.friendly);
      expect(toneAt('18:00'), ReminderTone.impatient);
    });

    test('minutes left come from the lead goal', () {
      expect(today.first.minutesLeft, 15);
      final progressed = plan(
        snap(sampleGoals(), progress: {2: (done: false, minutesLeft: 5)}),
        at('09:30'),
      );
      expect(progressed.first.minutesLeft, 5);
    });
  });

  group('quiet hours', () {
    test('across midnight: nothing between 22:30 and 07:00', () {
      final all = plan(snap([rGoal(1, start: '06:00')]), at('05:00'));
      for (final r in all) {
        final m = dhaka.minutesOf(r.at);
        expect(m >= 420 && m < 1350, isTrue, reason: hm(r.at));
      }
      expect(hm(all.first.at), '07:00');
    });

    test('within one day: a 13:00–14:00 break is silent', () {
      final quiet = const QuietHours(start: 13 * 60, end: 14 * 60);
      final today = onDay(
        plan(snap([rGoal(1, start: '12:00')], quiet: quiet), at('11:00')),
        day1,
      );
      expect(times(today).take(3), ['12:00', '12:45', '14:00']);
      expect(today.last.isFinal, isTrue);
      expect(hm(today.last.at), '23:45');
    });

    test('a start inside quiet hours waits for them to end', () {
      final quiet = const QuietHours(start: 22 * 60, end: 10 * 60);
      final today = plan(
        snap([rGoal(1, start: '08:00')], quiet: quiet),
        at('07:00'),
      );
      expect(hm(today.first.at), '10:00');
    });

    test('no quiet hours: the final reminder is at 23:45', () {
      final quiet = const QuietHours(start: 0, end: 0);
      final today = onDay(
        plan(snap([rGoal(1)], quiet: quiet), at('08:00')),
        day1,
      );
      expect(hm(today.last.at), '23:45');
      expect(today.last.isFinal, isTrue);
    });
  });

  group('several goals', () {
    test('a goal starting right after a reminder joins the cadence', () {
      final goals = [
        rGoal(1),
        rGoal(2, start: '09:47', intensity: ReminderIntensity.crazy),
      ];
      final today = onDay(plan(snap(goals), at('08:00')), day1);
      expect(times(today).take(4), ['09:00', '09:45', '09:55', '10:05']);
    });

    test('only goals scheduled today and switched on are included', () {
      final tuesdayOff = WeekdaySet.of([1, 3, 4, 5, 6, 7]);
      final goals = [
        rGoal(1, days: tuesdayOff),
        rGoal(2, enabled: false),
        rGoal(3, start: '10:00'),
      ];
      final all = plan(snap(goals), at('08:00'));
      final today = onDay(all, day1);
      expect(today.map((r) => r.leadGoalId).toSet(), {3});
      expect(today.expand((r) => r.otherGoalIds), isEmpty);
      // Goal 1 is back on Wednesday.
      expect(onDay(all, day1.addDays(1)).any((r) => r.leadGoalId == 1), isTrue);
      expect(all.any((r) => r.leadGoalId == 2), isFalse);
    });

    test('the master switch silences everything', () {
      expect(plan(snap(sampleGoals(), master: false), at('08:00')), isEmpty);
    });
  });

  test('ids are unique, on whole minutes and in the reminder range', () {
    final all = plan(snap(sampleGoals()), at('06:30'));
    expect(all.map((r) => r.id).toSet(), hasLength(all.length));
    for (final r in all) {
      expect(r.at.second + r.at.millisecond + r.at.microsecond, 0);
      expect(ReminderIds.isReminder(r.id), isTrue);
      expect(r.id, ReminderIds.forInstant(r.at));
    }
  });
}
