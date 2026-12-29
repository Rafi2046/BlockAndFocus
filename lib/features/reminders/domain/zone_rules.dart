import '../../../core/time/local_date.dart';

/// Converts between instants and the user's wall clock. A planner input, so
/// time zone changes are testable without touching the host's zone.
abstract interface class ZoneRules {
  /// The instant (UTC) of [minutes] after local midnight on [date]. Minutes
  /// may reach 1440 (the next midnight).
  DateTime instantOf(LocalDate date, int minutes);

  /// The local date [instant] falls on.
  LocalDate dateOf(DateTime instant);

  /// Minutes after local midnight at [instant].
  int minutesOf(DateTime instant);
}

/// The device's own time zone, read from `DateTime`'s local conversion.
final class DeviceZone implements ZoneRules {
  const DeviceZone();

  @override
  DateTime instantOf(LocalDate date, int minutes) =>
      DateTime(date.year, date.month, date.day, 0, minutes).toUtc();

  @override
  LocalDate dateOf(DateTime instant) =>
      LocalDate.fromDateTime(instant.toLocal());

  @override
  int minutesOf(DateTime instant) {
    final local = instant.toLocal();
    return local.hour * 60 + local.minute;
  }
}

/// A zone with a constant UTC offset (Asia/Dhaka is +6:00 all year).
final class FixedOffsetZone implements ZoneRules {
  const FixedOffsetZone(this.offset);

  final Duration offset;

  @override
  DateTime instantOf(LocalDate date, int minutes) => DateTime.utc(
    date.year,
    date.month,
    date.day,
    0,
    minutes,
  ).subtract(offset);

  @override
  LocalDate dateOf(DateTime instant) =>
      LocalDate.fromDateTime(instant.toUtc().add(offset));

  @override
  int minutesOf(DateTime instant) {
    final shifted = instant.toUtc().add(offset);
    return shifted.hour * 60 + shifted.minute;
  }
}
