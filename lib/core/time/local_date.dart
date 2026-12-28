import 'package:flutter/foundation.dart';

import 'clock.dart';

/// A calendar date with no time of day and no time zone.
///
/// Streaks and daily logs are keyed by [LocalDate], never by comparing
/// [DateTime]s. Day arithmetic runs on UTC midnights, so daylight-saving
/// transitions can't produce 23- or 25-hour days.
@immutable
final class LocalDate implements Comparable<LocalDate> {
  /// Throws [ArgumentError] if the date doesn't exist (e.g. 2026-02-30).
  factory LocalDate(int year, int month, int day) {
    final utc = DateTime.utc(year, month, day);
    if (utc.year != year || utc.month != month || utc.day != day) {
      throw ArgumentError('Invalid date: $year-$month-$day');
    }
    return LocalDate._(year, month, day);
  }

  const LocalDate._(this.year, this.month, this.day);

  /// The calendar date [dateTime] falls on, in its own time zone. Pass a local
  /// [DateTime] to get the date the user was in.
  factory LocalDate.fromDateTime(DateTime dateTime) =>
      LocalDate._(dateTime.year, dateTime.month, dateTime.day);

  /// Today's date for the user, read from [clock].
  factory LocalDate.today(Clock clock) =>
      LocalDate.fromDateTime(clock.now().toLocal());

  /// Parses `yyyy-MM-dd`. Throws [FormatException] for any other shape.
  factory LocalDate.parse(String value) {
    final match = _isoPattern.firstMatch(value);
    if (match == null) throw FormatException('Expected yyyy-MM-dd', value);
    try {
      return LocalDate(
        int.parse(match[1]!),
        int.parse(match[2]!),
        int.parse(match[3]!),
      );
    } on ArgumentError {
      throw FormatException('Date does not exist', value);
    }
  }

  static final RegExp _isoPattern = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');

  final int year;
  final int month;
  final int day;

  /// ISO weekday: Monday is 1, Sunday is 7.
  int get weekday => _utcMidnight.weekday;

  DateTime get _utcMidnight => DateTime.utc(year, month, day);

  LocalDate addDays(int days) =>
      LocalDate.fromDateTime(DateTime.utc(year, month, day + days));

  /// Whole days from this date to [other]; negative if [other] is earlier.
  int daysUntil(LocalDate other) =>
      other._utcMidnight.difference(_utcMidnight).inDays;

  bool isBefore(LocalDate other) => compareTo(other) < 0;

  bool isAfter(LocalDate other) => compareTo(other) > 0;

  /// Local midnight of this date, for formatting with `intl` only.
  DateTime toDateTime() => DateTime(year, month, day);

  /// `yyyy-MM-dd`, the storage format.
  String toIsoString() {
    final y = year.toString().padLeft(4, '0');
    final m = month.toString().padLeft(2, '0');
    final d = day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  @override
  int compareTo(LocalDate other) {
    if (year != other.year) return year.compareTo(other.year);
    if (month != other.month) return month.compareTo(other.month);
    return day.compareTo(other.day);
  }

  @override
  bool operator ==(Object other) =>
      other is LocalDate &&
      other.year == year &&
      other.month == month &&
      other.day == day;

  @override
  int get hashCode => Object.hash(year, month, day);

  @override
  String toString() => toIsoString();
}
