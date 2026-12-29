import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/time/local_date.dart';
import '../../focus/data/session_mapper.dart';
import '../../goals/data/mappers.dart';
import '../domain/quiet_hours.dart';
import '../domain/reminder_snapshot.dart';
import 'reminder_store.dart';

/// Reads everything the planner needs in one read transaction, so the
/// snapshot is consistent even while another connection writes.
final class SnapshotLoader {
  SnapshotLoader(this._db) : _store = ReminderStore(_db);

  final AppDatabase _db;
  final ReminderStore _store;

  Future<ReminderSnapshot> load(LocalDate today) async {
    final state = await _store.state();
    return _db.transaction(() async {
      final goalRows = await (_db.select(
        _db.goals,
      )..where((g) => g.archivedAt.isNull() & g.deletedAt.isNull())).get();
      final logs = await (_db.select(
        _db.dailyLogs,
      )..where((l) => l.date.equalsValue(today))).get();
      final sessionRow =
          await (_db.select(_db.focusSessions)
                ..where((s) => s.state.isIn(const ['running', 'paused'])))
              .getSingleOrNull();
      final muted = await _store.mutesOn(today);

      final session = sessionRow?.toDomain();
      return ReminderSnapshot(
        date: today,
        goals: [
          for (final row in goalRows..sort((a, b) => a.id.compareTo(b.id)))
            _goal(row),
        ],
        progress: {
          for (final log in logs)
            log.goalId: (
              done: log.status == 'completed',
              minutesLeft: _minutesLeft(log),
            ),
        },
        mutedToday: muted,
        session: session == null
            ? null
            : SessionInfo(
                goalId: session.goalId,
                date: session.date,
                running: session.isRunning,
                completesAt: session.completesAt,
                pausedAt: session.pausedAt,
              ),
        settings: ReminderSettings(
          masterEnabled: state.masterEnabled,
          quietHours: QuietHours(start: state.quietStart, end: state.quietEnd),
          snoozedUntil: state.snoozedUntil?.toUtc(),
          fastIntervals: state.fastIntervals,
          localeTag: state.localeTag,
        ),
      );
    });
  }

  static ReminderGoal _goal(GoalRow row) {
    final goal = row.toDomain();
    return ReminderGoal(
      id: goal.id,
      title: goal.title,
      targetMinutes: goal.targetMinutes,
      repeatDays: goal.repeatDays,
      startDate: goal.startDate,
      reminder: goal.reminder,
    );
  }

  static int _minutesLeft(DailyLogRow log) {
    final left = log.targetMinutes * 60 - log.completedSeconds;
    return left <= 0 ? 0 : (left + 59) ~/ 60;
  }
}
