import 'package:flutter/foundation.dart';

/// A set of ISO weekdays (Monday = 1 … Sunday = 7), stored as a 7-bit mask
/// with Monday in bit 0.
@immutable
final class WeekdaySet {
  const WeekdaySet.fromMask(this.mask) : assert(mask >= 0 && mask <= 127);

  factory WeekdaySet.of(Iterable<int> weekdays) {
    var mask = 0;
    for (final day in weekdays) {
      RangeError.checkValueInInterval(day, DateTime.monday, DateTime.sunday);
      mask |= _bit(day);
    }
    return WeekdaySet.fromMask(mask);
  }

  static const WeekdaySet none = WeekdaySet.fromMask(0);
  static const WeekdaySet everyDay = WeekdaySet.fromMask(127);

  /// Monday to Friday.
  static const WeekdaySet workdays = WeekdaySet.fromMask(31);

  final int mask;

  static int _bit(int weekday) => 1 << (weekday - 1);

  bool contains(int weekday) => mask & _bit(weekday) != 0;

  bool get isEmpty => mask == 0;

  WeekdaySet toggle(int weekday) => WeekdaySet.fromMask(mask ^ _bit(weekday));

  /// Weekdays in ISO order.
  List<int> get days => [
    for (var d = DateTime.monday; d <= DateTime.sunday; d++)
      if (contains(d)) d,
  ];

  @override
  bool operator ==(Object other) => other is WeekdaySet && other.mask == mask;

  @override
  int get hashCode => mask.hashCode;

  @override
  String toString() => 'WeekdaySet($days)';
}
