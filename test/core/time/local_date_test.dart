import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/time/local_date.dart';

import '../../helpers/fake_clock.dart';

void main() {
  group('construction', () {
    test('rejects dates that do not exist', () {
      expect(() => LocalDate(2026, 2, 29), throwsArgumentError);
      expect(() => LocalDate(2026, 4, 31), throwsArgumentError);
      expect(() => LocalDate(2026, 13, 1), throwsArgumentError);
      expect(() => LocalDate(2026, 1, 0), throwsArgumentError);
    });

    test('accepts leap days', () {
      expect(LocalDate(2028, 2, 29).day, 29);
      expect(LocalDate(2000, 2, 29).day, 29);
      expect(() => LocalDate(2100, 2, 29), throwsArgumentError);
    });

    test('fromDateTime drops the time of day', () {
      final late = DateTime(2026, 12, 28, 23, 59, 59, 999);
      expect(LocalDate.fromDateTime(late), LocalDate(2026, 12, 28));
    });

    test('today reads the injected clock', () {
      final clock = FakeClock(DateTime(2026, 12, 31, 23, 59));
      expect(LocalDate.today(clock), LocalDate(2026, 12, 31));
      clock.advance(const Duration(minutes: 1));
      expect(LocalDate.today(clock), LocalDate(2027, 1, 1));
    });
  });

  group('arithmetic', () {
    test('addDays rolls over months, years and leap days', () {
      expect(LocalDate(2026, 1, 31).addDays(1), LocalDate(2026, 2, 1));
      expect(LocalDate(2026, 12, 31).addDays(1), LocalDate(2027, 1, 1));
      expect(LocalDate(2028, 2, 28).addDays(1), LocalDate(2028, 2, 29));
      expect(LocalDate(2026, 3, 1).addDays(-1), LocalDate(2026, 2, 28));
      expect(LocalDate(2026, 1, 1).addDays(365), LocalDate(2027, 1, 1));
    });

    test('daysUntil counts whole days in both directions', () {
      final start = LocalDate(2026, 12, 28);
      expect(start.daysUntil(start), 0);
      expect(start.daysUntil(LocalDate(2027, 1, 4)), 7);
      expect(LocalDate(2027, 1, 4).daysUntil(start), -7);
      expect(LocalDate(2028, 1, 1).daysUntil(LocalDate(2029, 1, 1)), 366);
    });

    test('is unaffected by daylight-saving transitions', () {
      // EU and US clocks change on these dates; a DateTime difference in
      // local time would be 23 or 25 hours.
      expect(LocalDate(2026, 3, 28).daysUntil(LocalDate(2026, 3, 30)), 2);
      expect(LocalDate(2026, 10, 24).daysUntil(LocalDate(2026, 10, 26)), 2);
      expect(LocalDate(2026, 3, 7).addDays(2), LocalDate(2026, 3, 9));
    });

    test('weekday is ISO, Monday = 1', () {
      expect(LocalDate(2026, 12, 28).weekday, DateTime.monday);
      expect(LocalDate(2027, 1, 3).weekday, DateTime.sunday);
    });
  });

  group('comparison', () {
    test('equality and hashCode follow the calendar date', () {
      expect(LocalDate(2026, 5, 1), LocalDate(2026, 5, 1));
      expect(LocalDate(2026, 5, 1).hashCode, LocalDate(2026, 5, 1).hashCode);
      expect(LocalDate(2026, 5, 1), isNot(LocalDate(2026, 5, 2)));
    });

    test('orders by year, then month, then day', () {
      final dates = [
        LocalDate(2027, 1, 1),
        LocalDate(2026, 12, 31),
        LocalDate(2026, 2, 15),
      ]..sort();
      expect(dates.map((d) => d.toIsoString()), [
        '2026-02-15',
        '2026-12-31',
        '2027-01-01',
      ]);
      expect(LocalDate(2026, 1, 2).isAfter(LocalDate(2026, 1, 1)), isTrue);
      expect(LocalDate(2026, 1, 1).isBefore(LocalDate(2026, 1, 2)), isTrue);
    });
  });

  group('ISO format', () {
    test('round-trips with zero padding', () {
      final date = LocalDate(987, 3, 4);
      expect(date.toIsoString(), '0987-03-04');
      expect(LocalDate.parse('0987-03-04'), date);
    });

    test('rejects malformed or impossible strings', () {
      for (final input in [
        '2026-2-01',
        '2026/02/01',
        '20260201',
        '',
        '2026-02-30',
      ]) {
        expect(
          () => LocalDate.parse(input),
          throwsFormatException,
          reason: input,
        );
      }
    });
  });
}
