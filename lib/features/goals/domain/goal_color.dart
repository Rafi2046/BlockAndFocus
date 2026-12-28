/// Accent colors a goal can use. Stored by name; the theme's `GoalPalette`
/// gives each an AA-checked fill and ink for light and dark.
enum GoalColor {
  terracotta,
  honey,
  sage,
  teal,
  sky,
  slate;

  static GoalColor fromKey(String key) =>
      values.asNameMap()[key] ?? GoalColor.terracotta;
}
