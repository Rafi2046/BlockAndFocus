import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/focus/views/focus_screen.dart';
import '../../features/gallery/views/gallery_screen.dart';
import '../../features/goals/views/archived_goals_screen.dart';
import '../../features/goals/views/goal_details_screen.dart';
import '../../features/goals/views/goal_editor_screen.dart';
import '../../features/reminders/views/battery_help_screen.dart';
import '../../features/reminders/views/reminder_debug_screen.dart';
import '../../features/settings/views/settings_screen.dart';
import '../../features/streak/views/streak_screen.dart';
import '../../features/today/views/today_screen.dart';
import 'app_shell.dart';
import 'routes.dart';

/// Full-screen routes (editor, details) cover the tab bar.
final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: Routes.today,
    debugLogDiagnostics: kDebugMode,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(
          navigationShell: shell,
          onToday: state.uri.path == Routes.today,
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.today,
                builder: (context, state) => const TodayScreen(),
                routes: goalRoutes,
              ),
            ],
          ),
          _branch(Routes.streak, const StreakScreen()),
          _branch(Routes.settings, const SettingsScreen()),
        ],
      ),
      // Above the shell: no bottom navigation while focusing.
      GoRoute(
        path: '/focus/:id',
        builder: (context, state) =>
            FocusScreen(sessionId: int.parse(state.pathParameters['id']!)),
      ),
      GoRoute(
        path: Routes.batteryHelp,
        builder: (context, state) => const BatteryHelpScreen(),
      ),
      if (kDebugMode) ...[
        GoRoute(
          path: Routes.gallery,
          builder: (context, state) => const GalleryScreen(),
        ),
        GoRoute(
          path: Routes.debugReminders,
          builder: (context, state) => const ReminderDebugScreen(),
        ),
      ],
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

/// Goal screens, nested under Today so its tab stays selected.
final List<RouteBase> goalRoutes = [
  GoRoute(
    path: 'goal/new',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) => const GoalEditorScreen(),
  ),
  GoRoute(
    path: 'archived',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) => const ArchivedGoalsScreen(),
  ),
  GoRoute(
    path: 'goal/:id',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        GoalDetailsScreen(goalId: int.parse(state.pathParameters['id']!)),
  ),
  GoRoute(
    path: 'goal/:id/edit',
    parentNavigatorKey: rootNavigatorKey,
    builder: (context, state) =>
        GoalEditorScreen(goalId: int.parse(state.pathParameters['id']!)),
  ),
];

StatefulShellBranch _branch(String path, Widget screen) {
  return StatefulShellBranch(
    routes: [GoRoute(path: path, builder: (context, state) => screen)],
  );
}
