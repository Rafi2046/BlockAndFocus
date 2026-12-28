/// Icons a goal can show. Stored by name; the view maps each to an icon.
enum GoalIcon {
  book,
  language,
  exercise,
  study,
  meditate,
  water,
  music,
  code,
  write,
  walk,
  art,
  sleep;

  static GoalIcon fromKey(String key) =>
      values.asNameMap()[key] ?? GoalIcon.book;
}
