import 'goal_color.dart';
import 'goal_draft.dart';
import 'goal_icon.dart';
import 'weekday_set.dart';

/// Starting points in the editor. Titles are localized by the view and
/// passed to [apply], so stored titles are in the user's language.
enum GoalPreset {
  read(GoalIcon.book, GoalColor.honey, 20, WeekdaySet.everyDay),
  language(GoalIcon.language, GoalColor.teal, 15, WeekdaySet.everyDay),
  exercise(
    GoalIcon.exercise,
    GoalColor.terracotta,
    30,
    WeekdaySet.fromMask(0x15), // Mon, Wed, Fri
  ),
  study(GoalIcon.study, GoalColor.sky, 45, WeekdaySet.workdays);

  const GoalPreset(this.icon, this.color, this.minutes, this.days);

  final GoalIcon icon;
  final GoalColor color;
  final int minutes;
  final WeekdaySet days;

  GoalDraft apply(String localizedTitle) => GoalDraft(
    title: localizedTitle,
    icon: icon,
    color: color,
    targetMinutes: minutes,
    repeatDays: days,
  );
}
