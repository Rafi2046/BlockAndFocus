import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/focus/widgets/focus_open_listener.dart';
import '../../features/focus/widgets/mini_session_bar.dart';
import '../../features/reminders/widgets/reminder_start_listener.dart';
import '../l10n/l10n.dart';
import '../theme/theme_context.dart';

/// Bottom navigation around the three top-level tabs. Each tab keeps its own
/// navigation stack.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: FocusOpenListener(
        child: ReminderStartListener(child: navigationShell),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const MiniSessionBar(),
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: context.colors.borderSubtle,
                  width: context.elevation.borderWidth,
                ),
              ),
            ),
            child: NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: (index) => navigationShell.goBranch(
                index,
                initialLocation: index == navigationShell.currentIndex,
              ),
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.today_outlined),
                  selectedIcon: const Icon(Icons.today_sharp),
                  label: l10n.navToday,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.local_fire_department_outlined),
                  selectedIcon: const Icon(Icons.local_fire_department_sharp),
                  label: l10n.navStreak,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.settings_outlined),
                  selectedIcon: const Icon(Icons.settings_sharp),
                  label: l10n.navSettings,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
