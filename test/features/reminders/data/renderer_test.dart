import 'dart:io';
import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/l10n/l10n.dart';
import 'package:goal_app/features/reminders/data/reminder_engine.dart';
import 'package:goal_app/features/reminders/data/reminder_payload.dart';
import 'package:goal_app/features/reminders/data/reminder_renderer.dart';
import 'package:goal_app/features/reminders/domain/planned_reminder.dart';

PlannedReminder reminder(ReminderTone tone, {List<int> others = const []}) =>
    PlannedReminder(
      id: 10001,
      at: DateTime.utc(2026, 12, 29, 3),
      tone: tone,
      line: 0,
      leadGoalId: 1,
      otherGoalIds: others,
      minutesLeft: 12,
      dayNumber: 1,
    );

void main() {
  final bn = ReminderRenderer(
    lookupAppLocalizations(const Locale('bn')),
    withLargeIcon: true,
  );
  final titles = {1: 'বই পড়া', 2: 'হাঁটা', 3: 'তিলাওয়াত', 4: 'A', 5: 'B'};

  test('Bangla body names the goal, minutes in Bangla digits, and others', () {
    final content = bn.render(
      reminder(ReminderTone.friendly, others: [2, 3]),
      titles,
    );
    expect(content.body, 'বই পড়া · ১২ মিনিট বাকি\nআর বাকি: হাঁটা, তিলাওয়াত');
    expect(content.title, 'কা! বই পড়া এখনও বাকি।');
    expect(content.actions.map((a) => a.label), [
      'শুরু করি',
      '১৫ মিনিট পরে',
      'আজ আর না',
    ]);
  });

  test('a paused session says so; long lists are counted', () {
    final paused = bn.render(
      reminder(ReminderTone.paused, others: [2, 3, 4, 5]),
      titles,
    );
    expect(paused.body, startsWith('বই পড়া · থেমে আছে, ১২ মিনিট বাকি'));
    expect(paused.body, endsWith('হাঁটা, তিলাওয়াত, A +1'));
  });

  test('the payload carries the lead goal and the timeout', () {
    final content = bn.render(
      reminder(ReminderTone.friendly),
      titles,
      timeout: const Duration(minutes: 46),
    );
    expect(content.payload, 'reminder:1:46');
    expect(ReminderPayload.goalId(content.payload), 1);
    expect(content.timeoutAfter, const Duration(minutes: 46));
  });

  test('every pose has a bundled icon, kept from resource shrinking', () {
    expect(kakuLargeIcons, isTrue);
    final keep = File('android/app/src/main/res/raw/keep.xml')
        .readAsStringSync();
    for (final tone in ReminderTone.values) {
      final name = ReminderRenderer.largeIconFor(tone);
      expect(
        File('android/app/src/main/res/drawable-nodpi/$name.png').existsSync(),
        isTrue,
        reason: name,
      );
      expect(keep, contains('@drawable/$name'));
      expect(bn.render(reminder(tone), titles).largeIcon, name);
    }
  });
}
