import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/notifications/notification_providers.dart';
import '../../../core/time/clock.dart';
import '../domain/planned_reminder.dart';
import '../domain/reminder_budget.dart';
import '../domain/reminder_snapshot.dart';
import '../data/snapshot_loader.dart';
import 'reminder_coordinator.dart';
import 'reminder_permissions.dart';
import 'reminder_providers.dart';

/// Everything the debug screen shows, read at one moment.
@immutable
final class ReminderDebugReport {
  const ReminderDebugReport({
    required this.now,
    required this.snapshot,
    required this.plan,
    required this.pendingIds,
    required this.lastFired,
    required this.lastPlannedAt,
    required this.lastAction,
    required this.lastActionAt,
    required this.permissions,
  });

  final DateTime now;
  final ReminderSnapshot snapshot;
  final List<PlannedReminder> plan;

  /// Reminder ids the plugin has pending.
  final Set<int> pendingIds;
  final ReminderLogRow? lastFired;
  final DateTime? lastPlannedAt;
  final String? lastAction;
  final DateTime? lastActionAt;
  final ReminderPermissionStatus? permissions;

  Set<int> get planIds => {for (final r in plan) r.id};
  Set<int> get missing => planIds.difference(pendingIds);
  Set<int> get extra => pendingIds.difference(planIds);
  int get budget => ReminderBudget.android.total;
}

/// Debug builds only: the plan, what the plugin holds, and controls.
class ReminderDebugViewModel extends AsyncNotifier<ReminderDebugReport> {
  @override
  Future<ReminderDebugReport> build() async {
    final db = ref.watch(appDatabaseProvider);
    final engine = ref.read(reminderEngineProvider);
    final store = ref.read(reminderStoreProvider);
    final now = ref.read(clockProvider).now().toUtc();
    final snapshot = await SnapshotLoader(db)
        .load(engine.planner.zone.dateOf(now));
    final pending = await ref.read(notificationServiceProvider).pending();
    final state = await store.state();
    return ReminderDebugReport(
      now: now,
      snapshot: snapshot,
      plan: engine.planner.plan(snapshot, now),
      pendingIds: {
        for (final p in pending)
          if (ReminderIds.isReminder(p.id)) p.id,
      },
      lastFired: await store.lastFired(now),
      lastPlannedAt: await store.lastPlannedAt(),
      lastAction: state.lastAction,
      lastActionAt: state.lastActionAt,
      permissions: await ref.read(reminderPermissionsProvider.future),
    );
  }

  Future<void> _then(Future<void> Function() action) async {
    await action();
    ref.invalidateSelf();
    await future;
  }

  Future<void> replan({bool force = false}) => _then(
    () =>
        ref.read(reminderCoordinatorProvider.notifier).replanNow(force: force),
  );

  Future<void> setFast(bool fast) =>
      _then(() => ref.read(reminderStoreProvider).setFastIntervals(fast));

  Future<void> clearSnoozeAndMutes() => _then(() async {
    final store = ref.read(reminderStoreProvider);
    await store.clearSnooze();
    await store.clearMutes(
      ref
          .read(reminderEngineProvider)
          .planner
          .zone
          .dateOf(ref.read(clockProvider).now()),
    );
  });
}

final reminderDebugProvider =
    AsyncNotifierProvider<ReminderDebugViewModel, ReminderDebugReport>(
      ReminderDebugViewModel.new,
    );
