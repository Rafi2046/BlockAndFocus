import 'package:flutter/foundation.dart';

/// Minutes `[start, end)` of a day.
typedef MinuteWindow = ({int start, int end});

/// When Kaku stays silent. Minutes after local midnight; the range may cross
/// midnight (22:30–07:00). Equal start and end means no quiet hours.
@immutable
final class QuietHours {
  const QuietHours({required this.start, required this.end})
    : assert(start >= 0 && start < 1440 && end >= 0 && end < 1440);

  static const QuietHours standard = QuietHours(start: 22 * 60 + 30, end: 420);

  final int start;
  final int end;

  bool get crossesMidnight => start > end;

  bool contains(int minute) {
    if (start == end) return false;
    return crossesMidnight
        ? minute >= start || minute < end
        : minute >= start && minute < end;
  }

  /// The parts of a day outside quiet hours, in order.
  List<MinuteWindow> awakeWindows() {
    if (start == end) return const [(start: 0, end: 1440)];
    if (crossesMidnight) return [(start: end, end: start)];
    return [
      if (start > 0) (start: 0, end: start),
      if (end < 1440) (start: end, end: 1440),
    ];
  }

  /// When the day's last awake stretch ends: quiet start, or midnight.
  int get dayEnd => awakeWindows().last.end;

  @override
  bool operator ==(Object other) =>
      other is QuietHours && other.start == start && other.end == end;

  @override
  int get hashCode => Object.hash(start, end);
}
