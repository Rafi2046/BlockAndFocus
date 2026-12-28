import 'package:flutter/foundation.dart';

/// Pairs a wall-clock reading with a monotonic one, taken while the app is
/// in the foreground. Later readings reveal a manual clock change: the wall
/// clock moved by a different amount than real time did.
///
/// Discard the anchor when the app leaves the foreground: the monotonic
/// clock may pause in deep sleep, and comparing across that gap would
/// mistake sleep for a clock change.
@immutable
final class ForegroundAnchor {
  const ForegroundAnchor(this.wall, this.monotonic);

  /// UTC.
  final DateTime wall;
  final Duration monotonic;

  /// Smaller differences are timer jitter, not a clock change.
  static const Duration tolerance = Duration(seconds: 2);

  /// How far the wall clock jumped since the anchor (positive = forward),
  /// or [Duration.zero] within [tolerance].
  Duration wallJump(DateTime wallNow, Duration monotonicNow) {
    final wallDelta = wallNow.difference(wall);
    final realDelta = monotonicNow - monotonic;
    final jump = wallDelta - realDelta;
    return jump.abs() > tolerance ? jump : Duration.zero;
  }
}
