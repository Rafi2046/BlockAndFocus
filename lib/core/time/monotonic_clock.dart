import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Time since an arbitrary start that ignores wall-clock changes. It may not
/// advance while the device sleeps, so it is only compared with the wall
/// clock across a stretch the app spent continuously in the foreground.
abstract interface class MonotonicClock {
  Duration get elapsed;
}

final class StopwatchClock implements MonotonicClock {
  StopwatchClock() : _watch = Stopwatch()..start();

  final Stopwatch _watch;

  @override
  Duration get elapsed => _watch.elapsed;
}

final monotonicClockProvider = Provider<MonotonicClock>(
  (ref) => StopwatchClock(),
);
