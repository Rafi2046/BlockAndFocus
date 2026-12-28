import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/focus/widgets/focus_open_listener.dart';
import '../../features/focus/widgets/mini_session_bar.dart';
import '../../features/today/widgets/add_goal_fab.dart';
import '../l10n/l10n.dart';

/// Bottom navigation around the three top-level tabs. Each tab keeps its own
/// navigation stack.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: FocusOpenListener(child: navigationShell),
      floatingActionButton: navigationShell.currentIndex == 0
          ? const AddGoalFab()
          : null,
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const MiniSessionBar(),
          NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: (index) => navigationShell.goBranch(
              index,
              initialLocation: index == navigationShell.currentIndex,
            ),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.today_outlined),
                selectedIcon: const Icon(Icons.today),
                label: l10n.navToday,
              ),
              NavigationDestination(
                icon: const Icon(Icons.local_fire_department_outlined),
                selectedIcon: const Icon(Icons.local_fire_department),
                label: l10n.navStreak,
              ),
              NavigationDestination(
                icon: const Icon(Icons.settings_outlined),
                selectedIcon: const Icon(Icons.settings),
                label: l10n.navSettings,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
