import 'dart:async';

import 'package:drift/drift.dart' show TableUpdateQuery;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/l10n/app_locale_provider.dart';
import '../../../core/notifications/notification_providers.dart';
import '../../../core/time/current_date_provider.dart';
import '../data/reminder_engine.dart';
import 'reminder_providers.dart';

/// Keeps the schedule in step with the app. Re-plans (debounced) when:
/// - goals, today's logs, sessions, mutes or reminder settings change
///   (done, undo, edit, archive, delete, restore, start, pause, end; also
///   writes from the action isolate, via the external-write watcher);
/// - the date changes, or the app language (stored for the action isolate);
/// - the app resumes. If precise alerts were allowed or revoked meanwhile,
///   every reminder is scheduled again in the new mode.
class ReminderCoordinator extends Notifier<ReplanReport?> {
  static const Duration debounce = Duration(milliseconds: 300);

  Timer? _timer;
  bool _force = false;
  bool? _exact;

  ReminderEngine get _engine => ref.read(reminderEngineProvider);

  @override
  ReplanReport? build() {
    if (!ref.watch(reminderAutoPlanProvider)) return null;
    final db = ref.watch(appDatabaseProvider);
    final sub = db
        .tableUpdates(
          TableUpdateQuery.onAllTables([
            db.goals,
            db.dailyLogs,
            db.focusSessions,
            db.reminderMutes,
            db.reminderState,
          ]),
        )
        .listen((_) => schedule());
    ref.listen(currentDateProvider, (_, _) => schedule());
    ref.listen(appLocaleProvider, (_, locale) {
      unawaited(ref.read(reminderStoreProvider).setLocale(locale.languageCode));
    }, fireImmediately: true);
    final lifecycle = AppLifecycleListener(
      onResume: () => unawaited(_onResume()),
    );
    ref.onDispose(() {
      _timer?.cancel();
      lifecycle.dispose();
      unawaited(sub.cancel());
    });
    unawaited(_onResume());
    return null;
  }

  /// Asks for a re-plan soon; several requests make one re-plan.
  void schedule({bool force = false}) {
    _force |= force;
    _timer?.cancel();
    _timer = Timer(debounce, () => unawaited(_run()));
  }

  /// Re-plans at once, e.g. from the debug screen.
  Future<ReplanReport> replanNow({bool force = false}) async {
    _timer?.cancel();
    final report = await _engine.replan(force: force || _force);
    _force = false;
    if (ref.mounted) state = report;
    return report;
  }

  Future<void> _run() async {
    try {
      await replanNow();
    } on Object catch (error, stack) {
      // A failed re-plan keeps the previous schedule; the next trigger
      // tries again.
      FlutterError.reportError(
        FlutterErrorDetails(exception: error, stack: stack),
      );
    }
  }

  Future<void> _onResume() async {
    final exact = await ref
        .read(notificationServiceProvider)
        .canScheduleExact();
    final changed = _exact != null && exact != _exact;
    _exact = exact;
    if (ref.mounted) schedule(force: changed);
  }
}

final reminderCoordinatorProvider =
    NotifierProvider<ReminderCoordinator, ReplanReport?>(
      ReminderCoordinator.new,
    );
