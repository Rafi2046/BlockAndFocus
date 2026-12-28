/// How insistently reminders repeat. Stored now, used from Phase 4.
enum ReminderIntensity {
  gentle,
  normal,
  persistent;

  static ReminderIntensity fromKey(String key) =>
      values.asNameMap()[key] ?? ReminderIntensity.normal;
}
