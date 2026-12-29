import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/features/reminders/domain/planned_reminder.dart';
import 'package:goal_app/features/reminders/domain/reminder_snapshot.dart';

import '../planner_fixtures.dart';

void main() {
  final goals = sampleGoals();

  group('snooze pauses the whole stream', () {
    final now = at('18:02');
    final today = onDay(
      plan(
        snap(goals, snoozedUntil: now.add(const Duration(minutes: 15))),
        now,
      ),
      day1,
    );

    test('nothing for 15 minutes, then one reminder, then the grid', () {
      expect(times(today).take(3), ['18:17', '18:30', '18:40']);
      expect(today.first.leadGoalId, 3);
    });

    test('a snooze into quiet hours means nothing until they end', () {
      final late = at('22:20');
      final all = plan(
        snap(goals, snoozedUntil: late.add(const Duration(minutes: 15))),
        late,
      );
      expect(onDay(all, day1), isEmpty);
      expect(hm(all.first.at), '07:00');
    });
  });

  group('"not today" mutes one goal only', () {
    final today = onDay(plan(snap(goals, muted: {3}), at('16:00')), day1);

    test('the muted goal is never the lead or mentioned', () {
      expect(today.map((r) => r.leadGoalId), isNot(contains(3)));
      expect(today.expand((r) => r.otherGoalIds), isNot(contains(3)));
    });

    test('the stream continues for the others at their cadence', () {
      expect(times(today).take(3), ['16:30', '17:15', '18:00']);
    });

    test('tomorrow the muted goal is back', () {
      final all = plan(snap(goals, muted: {3}), at('16:00'));
      expect(onDay(all, day1.addDays(1)).last.leadGoalId, 3);
    });

    test("a mute from yesterday's snapshot doesn't carry over", () {
      final stale = snap(goals, muted: {3}, date: day1.addDays(-1));
      final today = onDay(plan(stale, at('17:30')), day1);
      expect(today.first.leadGoalId, 3);
    });
  });

  group('focus sessions', () {
    test('a running session silences everything until it completes', () {
      final session = SessionInfo(
        goalId: 2,
        date: day1,
        running: true,
        completesAt: at('10:20'),
      );
      final today = onDay(
        plan(snap(goals, session: session), at('10:00')),
        day1,
      );
      expect(hm(today.first.at), '11:00');
      // Its goal counts as done: only the Gentle goal remains until 17:00.
      expect(today.first.leadGoalId, 1);
      expect(today.any((r) => r.leadGoalId == 2), isFalse);
    });

    test('a paused session resumes reminders 15 minutes later', () {
      final session = SessionInfo(
        goalId: 2,
        date: day1,
        running: false,
        pausedAt: at('10:05').add(const Duration(seconds: 20)),
      );
      final today = onDay(
        plan(snap(goals, session: session), at('10:06')),
        day1,
      );
      expect(hm(today.first.at), '10:21');
      expect(today.first.tone, ReminderTone.paused);
      expect(today.first.leadGoalId, 2);
      // Half a cadence after the resume, the grid continues.
      expect(hm(today[1].at), '11:15');
    });
  });

  group('completion and undo', () {
    test('a done goal disappears; undo brings it back', () {
      final now = at('13:05');
      final done = plan(
        snap(goals, progress: {2: (done: true, minutesLeft: 0)}),
        now,
      );
      final today = onDay(done, day1);
      expect(today.any((r) => r.leadGoalId == 2), isFalse);
      expect(today.expand((r) => r.otherGoalIds), isNot(contains(2)));
      expect(hm(today.first.at), '15:00');

      final undone = plan(
        snap(goals, progress: {2: (done: false, minutesLeft: 20)}),
        now,
      );
      expect(hm(onDay(undone, day1).first.at), '13:30');
    });

    test('all done: nothing today, the fade days still come', () {
      final all = plan(
        snap(
          goals,
          progress: {
            for (final id in [1, 2, 3]) id: (done: true, minutesLeft: 0),
          },
        ),
        at('19:00'),
      );
      expect(onDay(all, day1), isEmpty);
      expect(onDay(all, day1.addDays(1)), hasLength(8));
    });
  });

  test('lines never repeat within 6 reminders of the same tone', () {
    final all = plan(snap(goals), at('06:30'));
    for (final tone in ReminderTone.values) {
      final lines = [
        for (final r in all)
          if (r.tone == tone && r.dayNumber == 1) r.line,
      ];
      for (var i = 0; i < lines.length; i++) {
        final window = linePoolSizes[tone]! - 1 < 6
            ? linePoolSizes[tone]! - 1
            : 6;
        final recent = lines.sublist(i - window < 0 ? 0 : i - window, i);
        expect(recent, isNot(contains(lines[i])), reason: '$tone at $i');
      }
    }
  });
}
