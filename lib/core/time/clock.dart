import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Source of the current instant. Logic reads time only through a [Clock] so
/// tests can pin it; never call `DateTime.now()` directly.
abstract interface class Clock {
  /// The current instant, in the device's local time zone.
  DateTime now();
}

/// The real wall clock.
final class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now();
}

/// Override in tests with a fixed or advancing clock.
final clockProvider = Provider<Clock>((ref) => const SystemClock());
