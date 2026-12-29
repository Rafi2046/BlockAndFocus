/// How many reminders the platform lets us keep pending.
///
/// iOS keeps at most 64 pending notifications per app. Android's
/// AlarmManager allows about 500 alarms per app (Samsung enforces a similar
/// cap); we stay at about a third of that.
enum ReminderBudget {
  /// 150 regular today + final + 21 fade = 172, plus timer and test.
  android(today: 150),

  /// 41 regular today + final + 21 fade = 63, plus the timer = 64.
  ios(today: 41);

  const ReminderBudget({required this.today});

  /// Regular reminders today, not counting the final one, which is always
  /// kept.
  final int today;

  /// Reminders on days 2–7 when the app isn't opened.
  static const List<int> fadeDays = [8, 5, 3, 2, 2, 1];

  int get total => today + 1 + fadeDays.fold(0, (a, b) => a + b);
}
