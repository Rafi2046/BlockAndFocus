import '../../../core/time/local_date.dart';
import 'planned_reminder.dart';

/// Picks Kaku's lines without storing anything: a seeded sequence per day
/// and tone, so the app and the action isolate pick the same lines.
final class LinePicker {
  LinePicker(this.date, this.poolSizes);

  /// Never the same line within this many notifications of one tone.
  static const int noRepeatWindow = 6;

  final LocalDate date;
  final Map<ReminderTone, int> poolSizes;
  final Map<ReminderTone, List<int>> _picked = {};
  final Map<ReminderTone, int> _state = {};

  /// The next line for [tone] in today's sequence.
  int next(ReminderTone tone) {
    final size = poolSizes[tone] ?? 1;
    final picked = _picked.putIfAbsent(tone, () => []);
    if (size <= 1) {
      picked.add(0);
      return 0;
    }
    final window = noRepeatWindow < size ? noRepeatWindow : size - 1;
    final recent = picked.length > window
        ? picked.sublist(picked.length - window)
        : picked;
    final choices = [
      for (var i = 0; i < size; i++)
        if (!recent.contains(i)) i,
    ];
    final line = choices[_random(tone) % choices.length];
    picked.add(line);
    return line;
  }

  /// xorshift32, seeded with FNV-1a of the date and tone.
  int _random(ReminderTone tone) {
    var x = _state[tone] ?? _seed('${date.toIsoString()}/${tone.name}');
    x ^= (x << 13) & 0xFFFFFFFF;
    x ^= x >> 17;
    x ^= (x << 5) & 0xFFFFFFFF;
    _state[tone] = x;
    return x;
  }

  static int _seed(String text) {
    var hash = 0x811C9DC5;
    for (final unit in text.codeUnits) {
      hash = ((hash ^ unit) * 0x01000193) & 0xFFFFFFFF;
    }
    return hash == 0 ? 1 : hash;
  }
}
