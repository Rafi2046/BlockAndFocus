import 'package:goal_app/core/time/monotonic_clock.dart';

/// A monotonic clock that only moves when told to.
class FakeMonotonicClock implements MonotonicClock {
  Duration _elapsed = Duration.zero;

  @override
  Duration get elapsed => _elapsed;

  void advance(Duration duration) => _elapsed += duration;
}
