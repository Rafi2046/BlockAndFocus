import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/l10n/clock_format.dart';
import 'package:goal_app/core/l10n/l10n.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  final bn = lookupAppLocalizations(const Locale('bn'));
  final en = lookupAppLocalizations(const Locale('en'));
  setUpAll(() => initializeDateFormatting());

  String clock(AppLocalizations l10n, String hm, {bool use24 = false}) {
    final [h, m] = hm.split(':').map(int.parse).toList();
    return formatClock(h * 60 + m, l10n: l10n, use24Hour: use24);
  }

  test('Bangla 12-hour names the part of the day', () {
    expect(clock(bn, '22:30'), 'রাত ১০:৩০');
    expect(clock(bn, '7:00'), 'সকাল ৭:০০');
    expect(clock(bn, '0:00'), 'রাত ১২:০০');
    expect(clock(bn, '4:30'), 'ভোর ৪:৩০');
    expect(clock(bn, '12:00'), 'দুপুর ১২:০০');
    expect(clock(bn, '15:10'), 'বিকেল ৩:১০');
    expect(clock(bn, '18:45'), 'সন্ধ্যা ৬:৪৫');
    expect(clock(bn, '20:00'), 'রাত ৮:০০');
  });

  test('day parts switch at the expected hours', () {
    expect(
      [for (var h = 0; h < 24; h++) dayPartOf(h)],
      [
        ...List.filled(4, 'night'),
        ...List.filled(2, 'dawn'),
        ...List.filled(6, 'morning'),
        ...List.filled(3, 'noon'),
        ...List.filled(3, 'afternoon'),
        ...List.filled(2, 'evening'),
        ...List.filled(4, 'night'),
      ],
    );
  });

  test('24-hour follows the phone setting, in each language', () {
    expect(clock(bn, '22:30', use24: true), '২২:৩০');
    expect(clock(bn, '7:05', use24: true), '০৭:০৫');
    expect(clock(en, '22:30', use24: true), '22:30');
  });

  test('English 12-hour uses AM and PM', () {
    expect(clock(en, '22:30'), '10:30 PM');
    expect(clock(en, '7:00'), '7:00 AM');
  });

  test('minutes past midnight wrap', () {
    expect(clock(en, '0:00', use24: true), '00:00');
    expect(formatClock(24 * 60 + 10, l10n: en, use24Hour: true), '00:10');
  });
}
