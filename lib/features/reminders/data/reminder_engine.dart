import 'dart:async';
import 'dart:ui';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/notification_service.dart';
import '../../../core/settings/locale_controller.dart';
import '../../../core/time/clock.dart';
import '../../../core/time/local_date.dart';
import '../domain/planned_reminder.dart';
import '../domain/remindable.dart';
import '../domain/reminder_planner.dart';
import '../domain/reminder_snapshot.dart';
import 'reminder_applier.dart';
import 'reminder_payload.dart';
import 'reminder_renderer.dart';
import 'reminder_store.dart';
import 'snapshot_loader.dart';

/// Whether the `kaku_*` large icons are bundled. The app and the action
/// isolate must agree, so both read this.
const bool kakuLargeIcons = false;

typedef L10nFor = AppLocalizations Function(String? localeTag);

typedef ReplanReport = ({
  int reminders,
  int rounds,
  bool converged,
  ApplyStats stats,
});

/// Load → plan → render → apply, used by the app and by the background
/// action handler alike.
///
/// After applying, the engine reads its input again. If anything changed
/// meanwhile (another isolate completed a goal, say), the plan it applied
/// may be stale, so it plans and applies again. Each side writes its own
/// change before reading, so whichever finishes last holds the newest data.
final class ReminderEngine {
  ReminderEngine({
    required AppDatabase db,
    required this._service,
    required this._clock,
    this.planner = const ReminderPlanner(),
    L10nFor? l10nFor,
    this.withLargeIcon = kakuLargeIcons,
    this.beforeWrites,
  }) : _loader = SnapshotLoader(db),
       _store = ReminderStore(db),
       _l10nFor = l10nFor ?? deviceL10n;

  static const int maxRounds = 5;

  final ReminderPlanner planner;
  final bool withLargeIcon;

  /// Test hook: runs after the plan is made and before it's written.
  final Future<void> Function(int round)? beforeWrites;

  final NotificationService _service;
  final Clock _clock;
  final SnapshotLoader _loader;
  final ReminderStore _store;
  final L10nFor _l10nFor;
  Future<void> _queue = Future.value();

  ReminderStore get store => _store;

  /// The app's language if set, else the device's.
  static AppLocalizations deviceL10n(String? tag) => lookupAppLocalizations(
    tag != null
        ? Locale(tag)
        : resolveAppLocale(PlatformDispatcher.instance.locales),
  );

  /// Re-plans now; calls run one after another. [force] re-schedules every
  /// reminder, even unchanged ones: needed when precise alerts were
  /// allowed or revoked (Android drops exact alarms on revoke, but the
  /// plugin still lists them as pending).
  Future<ReplanReport> replan({bool force = false}) {
    final done = Completer<ReplanReport>();
    _queue = _queue.then((_) async {
      try {
        done.complete(await _run(force: force));
      } catch (error, stack) {
        done.completeError(error, stack);
      }
    });
    return done.future;
  }

  Future<ReplanReport> _run({required bool force}) async {
    var snapshot = await _loader.load(_today());
    var plan = const <PlannedReminder>[];
    ApplyStats stats = (scheduled: 0, cancelled: 0, unchanged: 0);
    for (var round = 1; round <= maxRounds; round++) {
      final now = _clock.now().toUtc();
      plan = planner.plan(snapshot, now);
      stats = await ReminderApplier(_service).apply(
        _render(plan, snapshot),
        beforeWrites: beforeWrites == null ? null : () => beforeWrites!(round),
        force: force && round == 1,
      );
      await _cleanTray(snapshot, now);
      final after = await _loader.load(_today());
      if (after == snapshot) {
        await _store.recordPlan(plan, now);
        return (
          reminders: plan.length,
          rounds: round,
          converged: true,
          stats: stats,
        );
      }
      snapshot = after;
    }
    await _store.recordPlan(plan, _clock.now());
    return (
      reminders: plan.length,
      rounds: maxRounds,
      converged: false,
      stats: stats,
    );
  }

  Map<int, (DateTime, NotificationContent)> _render(
    List<PlannedReminder> plan,
    ReminderSnapshot snapshot,
  ) {
    final renderer = ReminderRenderer(
      _l10nFor(snapshot.settings.localeTag),
      withLargeIcon: withLargeIcon,
    );
    final titles = {for (final g in snapshot.goals) g.id: g.title};
    return {
      for (var i = 0; i < plan.length; i++)
        plan[i].id: (
          plan[i].at,
          renderer.render(
            plan[i],
            titles,
            timeout: i + 1 < plan.length
                ? plan[i + 1].at.difference(plan[i].at) +
                      const Duration(minutes: 1)
                : null,
          ),
        ),
    };
  }

  /// Removes reminders in the tray that no longer apply.
  Future<void> _cleanTray(ReminderSnapshot snapshot, DateTime now) async {
    final remindable = remindableGoalIds(snapshot, now, planner.zone);
    final snoozed = snapshot.settings.snoozedUntil?.isAfter(now) ?? false;
    for (final shown in await _service.active()) {
      if (!ReminderIds.isReminder(shown.id)) continue;
      final goal = ReminderPayload.goalId(shown.payload);
      if (snoozed || goal == null || !remindable.contains(goal)) {
        await _service.cancel(shown.id);
      }
    }
  }

  LocalDate _today() => planner.zone.dateOf(_clock.now());
}
