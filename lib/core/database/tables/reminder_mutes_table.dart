import 'package:drift/drift.dart';

import '../converters.dart';
import 'goals_table.dart';

/// "আজ আর না": the goal gets no reminders on [date]. It isn't marked done,
/// and history (`daily_logs`) is never touched.
@DataClassName('ReminderMuteRow')
class ReminderMutes extends Table {
  IntColumn get goalId =>
      integer().references(Goals, #id, onDelete: KeyAction.cascade)();

  /// The local day the mute applies to.
  TextColumn get date => text().map(const LocalDateConverter())();

  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {goalId, date};
}
