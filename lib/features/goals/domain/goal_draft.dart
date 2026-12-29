import 'package:characters/characters.dart';
import 'package:flutter/foundation.dart';

import 'goal.dart';
import 'goal_color.dart';
import 'goal_icon.dart';
import 'goal_reminder.dart';
import 'weekday_set.dart';

/// Fields the editor validates, in on-screen order.
enum GoalField { title, minutes, days }

enum GoalFieldError { titleEmpty, titleTooLong, minutesOutOfRange, noDays }

/// The editor's working copy of a goal. Validation lives here so the rules
/// are the same for the editor and the repository.
@immutable
final class GoalDraft {
  const GoalDraft({
    required this.title,
    required this.icon,
    required this.color,
    required this.targetMinutes,
    required this.repeatDays,
    this.reminder = GoalReminder.standard,
  });

  factory GoalDraft.fromGoal(Goal goal) => GoalDraft(
    title: goal.title,
    icon: goal.icon,
    color: goal.color,
    targetMinutes: goal.targetMinutes,
    repeatDays: goal.repeatDays,
    reminder: goal.reminder,
  );

  static const GoalDraft blank = GoalDraft(
    title: '',
    icon: GoalIcon.book,
    color: GoalColor.terracotta,
    targetMinutes: 20,
    repeatDays: WeekdaySet.everyDay,
  );

  /// Counted in visible characters: "ক্ষ্ম" is one, not five.
  static const int titleMaxLength = 60;
  static const int minMinutes = 1;
  static const int maxMinutes = 600;
  static const List<int> quickMinutes = [5, 10, 15, 20, 30, 45, 60];

  final String title;
  final GoalIcon icon;
  final GoalColor color;

  /// Null while the custom minutes field is empty or not a number.
  final int? targetMinutes;
  final WeekdaySet repeatDays;
  final GoalReminder reminder;

  String get trimmedTitle => title.trim();

  static int visibleLength(String text) => text.characters.length;

  /// Errors by field; empty when the draft can be saved.
  Map<GoalField, GoalFieldError> validate() {
    final minutes = targetMinutes;
    final length = visibleLength(trimmedTitle);
    return {
      if (length == 0) GoalField.title: GoalFieldError.titleEmpty,
      if (length > titleMaxLength) GoalField.title: GoalFieldError.titleTooLong,
      if (minutes == null || minutes < minMinutes || minutes > maxMinutes)
        GoalField.minutes: GoalFieldError.minutesOutOfRange,
      if (repeatDays.isEmpty) GoalField.days: GoalFieldError.noDays,
    };
  }

  bool get isValid => validate().isEmpty;

  GoalDraft copyWith({
    String? title,
    GoalIcon? icon,
    GoalColor? color,
    int? Function()? targetMinutes,
    WeekdaySet? repeatDays,
    GoalReminder? reminder,
  }) {
    return GoalDraft(
      title: title ?? this.title,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      targetMinutes: targetMinutes != null
          ? targetMinutes()
          : this.targetMinutes,
      repeatDays: repeatDays ?? this.repeatDays,
      reminder: reminder ?? this.reminder,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is GoalDraft &&
      other.title == title &&
      other.icon == icon &&
      other.color == color &&
      other.targetMinutes == targetMinutes &&
      other.repeatDays == repeatDays &&
      other.reminder == reminder;

  @override
  int get hashCode =>
      Object.hash(title, icon, color, targetMinutes, repeatDays, reminder);
}
