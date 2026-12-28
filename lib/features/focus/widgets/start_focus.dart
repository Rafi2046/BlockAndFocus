import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../view_models/focus_launcher.dart';
import '../view_models/notification_permission.dart';
import 'notification_permission_sheet.dart';
import 'session_conflict_sheet.dart';

/// Starts (or returns to) a focus session for [goalId] and opens it,
/// resolving a conflict with another goal's session first.
Future<void> startFocus(BuildContext context, WidgetRef ref, int goalId) async {
  final permission = ref.read(notificationPermissionProvider);
  if (await permission.shouldAsk()) {
    if (!context.mounted) return;
    final allow = await explainNotifications(context);
    if (!context.mounted) return;
    // Dismissing the sheet still starts the session; it asks again next time.
    if (allow != null) await permission.answer(allow: allow);
    if (!context.mounted) return;
  }
  final launcher = ref.read(focusLauncherProvider);
  var outcome = await launcher.start(goalId);
  if (!context.mounted) return;
  if (outcome case StartConflict(:final active, :final activeGoalTitle)) {
    final choice = await chooseSessionConflict(context, activeGoalTitle);
    if (choice == null) return;
    outcome = choice == ConflictChoice.returnToActive
        ? Started(active.id)
        : await launcher.endAndStart(active.id, goalId);
    if (!context.mounted) return;
  }
  switch (outcome) {
    case Started(:final sessionId):
      await context.push(Routes.focus(sessionId));
    case StartFailed(:final failure):
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(failure.message(context.l10n))));
    case StartConflict():
      break;
  }
}
