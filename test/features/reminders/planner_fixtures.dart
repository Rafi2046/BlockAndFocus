import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/goals/domain/goal_reminder.dart';
import 'package:goal_app/features/goals/domain/reminder_intensity.dart';
import 'package:goal_app/features/goals/domain/weekday_set.dart';
import 'package:goal_app/features/reminders/domain/planned_reminder.dart';
import 'package:goal_app/features/reminders/domain/quiet_hours.dart';
import 'package:goal_app/features/reminders/domain/reminder_budget.dart';
import 'package:goal_app/features/reminders/domain/reminder_planner.dart';
import 'package:goal_app/features/reminders/domain/reminder_snapshot.dart';
import 'package:goal_app/features/reminders/domain/zone_rules.dart';

/// Asia/Dhaka.
const ZoneRules dhaka = FixedOffsetZone(Duration(hours: 6));

/// Tuesday.
final LocalDate day1 = LocalDate(2026, 12, 29);

/// [hhmm] like "09:45" on [date] (default [day1]) in Dhaka, as UTC.
DateTime at(String hhmm, {LocalDate? date, ZoneRules zone = dhaka}) {
  final [h, m] = hhmm.split(':').map(int.parse).toList();
  return zone.instantOf(date ?? day1, h * 60 + m);
}

/// "HH:mm" of [instant] in Dhaka.
String hm(DateTime instant, {ZoneRules zone = dhaka}) {
  final minutes = zone.minutesOf(instant);
  final h = (minutes ~/ 60).toString().padLeft(2, '0');
  final m = (minutes % 60).toString().padLeft(2, '0');
  return '$h:$m';
}

ReminderGoal rGoal(
  int id, {
  String? title,
  String start = '09:00',
  ReminderIntensity intensity = ReminderIntensity.normal,
  bool enabled = true,
  int target = 20,
  WeekdaySet days = WeekdaySet.everyDay,
}) {
  final [h, m] = start.split(':').map(int.parse).toList();
  return ReminderGoal(
    id: id,
    title: title ?? 'Goal $id',
    targetMinutes: target,
    repeatDays: days,
    startDate: LocalDate(2026, 12, 1),
    reminder: GoalReminder(
      enabled: enabled,
      startMinutes: h * 60 + m,
      intensity: intensity,
    ),
  );
}

/// তিলাওয়াত (Gentle 07:00), বই পড়া (Normal 09:00), হাঁটা (Crazy 17:00).
List<ReminderGoal> sampleGoals() => [
  rGoal(
    1,
    title: 'তিলাওয়াত',
    start: '07:00',
    intensity: ReminderIntensity.gentle,
    target: 15,
  ),
  rGoal(2, title: 'বই পড়া'),
  rGoal(
    3,
    title: 'হাঁটা',
    start: '17:00',
    intensity: ReminderIntensity.crazy,
    target: 30,
  ),
];

ReminderSnapshot snap(
  List<ReminderGoal> goals, {
  LocalDate? date,
  Map<int, GoalProgress> progress = const {},
  Set<int> muted = const {},
  SessionInfo? session,
  QuietHours quiet = QuietHours.standard,
  DateTime? snoozedUntil,
  bool master = true,
  bool fast = false,
}) => ReminderSnapshot(
  date: date ?? day1,
  goals: goals,
  progress: progress,
  mutedToday: muted,
  session: session,
  settings: ReminderSettings(
    masterEnabled: master,
    quietHours: quiet,
    snoozedUntil: snoozedUntil,
    fastIntervals: fast,
  ),
);

List<PlannedReminder> plan(
  ReminderSnapshot snapshot,
  DateTime now, {
  ZoneRules zone = dhaka,
  ReminderBudget budget = ReminderBudget.android,
}) => ReminderPlanner(zone: zone, budget: budget).plan(snapshot, now);

/// Reminders on [date] only.
List<PlannedReminder> onDay(
  List<PlannedReminder> all,
  LocalDate date, {
  ZoneRules zone = dhaka,
}) => all.where((r) => zone.dateOf(r.at) == date).toList();

List<String> times(List<PlannedReminder> reminders) =>
    reminders.map((r) => hm(r.at)).toList();
