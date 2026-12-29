/// How insistently reminders repeat.
///
/// [key] is what the database stores. Crazy keeps its original key,
/// `persistent`, so stored rows never need rewriting.
enum ReminderIntensity {
  /// Every 2 hours.
  gentle('gentle', Duration(hours: 2)),

  /// Every 45 minutes.
  normal('normal', Duration(minutes: 45)),

  /// Every 10 minutes. Opt-in, with a preview ("নাছোড়বান্দা" / "Crazy").
  crazy('persistent', Duration(minutes: 10));

  const ReminderIntensity(this.key, this.interval);

  final String key;
  final Duration interval;

  static ReminderIntensity fromKey(String key) => values.firstWhere(
    (value) => value.key == key,
    orElse: () => ReminderIntensity.normal,
  );
}
