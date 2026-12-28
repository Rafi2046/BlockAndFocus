import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:goal_app/features/goals/domain/goal_preset.dart';
import 'package:goal_app/features/goals/domain/weekday_set.dart';

import '../../../helpers/goal_fixtures.dart';

void main() {
  group('WeekdaySet', () {
    test('maps Monday to bit 0 and Sunday to bit 6', () {
      expect(WeekdaySet.of([DateTime.monday]).mask, 1);
      expect(WeekdaySet.of([DateTime.sunday]).mask, 64);
      expect(WeekdaySet.everyDay.days, [1, 2, 3, 4, 5, 6, 7]);
      expect(WeekdaySet.workdays.days, [1, 2, 3, 4, 5]);
    });

    test('toggles days on and off', () {
      final set = WeekdaySet.none.toggle(3).toggle(5);
      expect(set.days, [3, 5]);
      expect(set.toggle(3).days, [5]);
      expect(set.toggle(3).toggle(5).isEmpty, isTrue);
    });

    test('rejects weekdays outside 1–7', () {
      expect(() => WeekdaySet.of([0]), throwsRangeError);
      expect(() => WeekdaySet.of([8]), throwsRangeError);
    });
  });

  group('GoalDraft validation', () {
    const valid = GoalDraft.blank;

    test('accepts a complete draft', () {
      expect(valid.copyWith(title: 'Read').validate(), isEmpty);
    });

    test('requires a title after trimming', () {
      expect(valid.copyWith(title: '   ').validate(), {
        GoalField.title: GoalFieldError.titleEmpty,
      });
    });

    test('counts visible characters, so Bangla conjuncts count once', () {
      final bangla = 'ক্ষ্ম' * 60; // 60 characters, 300 code points
      expect(bangla.length, 300);
      expect(valid.copyWith(title: bangla).validate(), isEmpty);
      expect(valid.copyWith(title: '$banglaক').validate(), {
        GoalField.title: GoalFieldError.titleTooLong,
      });
      expect(valid.copyWith(title: '${'a' * 60}   ').validate(), isEmpty);
    });

    test('requires minutes between 1 and 600', () {
      for (final bad in [null, 0, 601, -5]) {
        final draft = valid.copyWith(title: 'x', targetMinutes: () => bad);
        expect(draft.validate(), {
          GoalField.minutes: GoalFieldError.minutesOutOfRange,
        }, reason: '$bad');
      }
      for (final ok in [1, 600]) {
        final draft = valid.copyWith(title: 'x', targetMinutes: () => ok);
        expect(draft.isValid, isTrue);
      }
    });

    test('requires at least one day and reports every error at once', () {
      final draft = valid.copyWith(
        targetMinutes: () => null,
        repeatDays: WeekdaySet.none,
      );
      expect(draft.validate().keys, [
        GoalField.title,
        GoalField.minutes,
        GoalField.days,
      ]);
    });

    test('presets produce valid drafts with the given title', () {
      for (final preset in GoalPreset.values) {
        final draft = preset.apply('Title');
        expect(draft.isValid, isTrue, reason: preset.name);
        expect(draft.title, 'Title');
      }
      expect(GoalPreset.exercise.days.days, [1, 3, 5]);
    });
  });

  group('Goal schedule', () {
    test('is scheduled only on repeat days from the start date', () {
      final goal = testGoal(
        startDate: LocalDate(2026, 12, 28), // Monday
        repeatDays: WeekdaySet.of([DateTime.monday, DateTime.wednesday]),
      );
      expect(goal.isScheduledOn(LocalDate(2026, 12, 21)), isFalse);
      expect(goal.isScheduledOn(LocalDate(2026, 12, 28)), isTrue);
      expect(goal.isScheduledOn(LocalDate(2026, 12, 29)), isFalse);
      expect(goal.isScheduledOn(LocalDate(2026, 12, 30)), isTrue);
      expect(
        goal.nextScheduledAfter(LocalDate(2026, 12, 28)),
        LocalDate(2026, 12, 30),
      );
    });
  });

  group('DailyLog', () {
    test('a completed day shows full progress whatever the minutes', () {
      final log = testLog(status: LogStatus.completed, completedSeconds: 0);
      expect(log.progress, 1);
      expect(
        testLog(completedSeconds: 5 * 60, targetMinutes: 20).progress,
        0.25,
      );
    });

    test('only today\'s manual completions can be undone', () {
      final today = LocalDate(2026, 12, 28);
      final manual = testLog(
        date: today,
        status: LogStatus.completed,
        method: CompletionMethod.manual,
      );
      expect(manual.canUndoOn(today), isTrue);
      expect(manual.canUndoOn(today.addDays(1)), isFalse);
      final timer = testLog(
        date: today,
        status: LogStatus.completed,
        method: CompletionMethod.timer,
      );
      expect(timer.canUndoOn(today), isFalse);
    });
  });
}
