import 'package:flutter/foundation.dart';

import 'reminder_intensity.dart';

/// A goal's reminder settings.
@immutable
final class GoalReminder {
  const GoalReminder({
    required this.enabled,
    required this.startMinutes,
    required this.intensity,
  });

  /// On, from 09:00, every 45 minutes.
  static const GoalReminder standard = GoalReminder(
    enabled: true,
    startMinutes: 9 * 60,
    intensity: ReminderIntensity.normal,
  );

  final bool enabled;

  /// Minutes after local midnight, 0–1439.
  final int startMinutes;
  final ReminderIntensity intensity;

  GoalReminder copyWith({
    bool? enabled,
    int? startMinutes,
    ReminderIntensity? intensity,
  }) => GoalReminder(
    enabled: enabled ?? this.enabled,
    startMinutes: startMinutes ?? this.startMinutes,
    intensity: intensity ?? this.intensity,
  );

  @override
  bool operator ==(Object other) =>
      other is GoalReminder &&
      other.enabled == enabled &&
      other.startMinutes == startMinutes &&
      other.intensity == intensity;

  @override
  int get hashCode => Object.hash(enabled, startMinutes, intensity);
}
