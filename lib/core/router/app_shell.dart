import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/focus/widgets/focus_open_listener.dart';
import '../../features/focus/widgets/mini_session_bar.dart';
import '../../features/reminders/widgets/reminder_start_listener.dart';
import '../../features/today/view_models/today_shows_session.dart';
import '../l10n/l10n.dart';
import '../theme/theme_context.dart';

/// Bottom navigation around the three top-level tabs. Each tab keeps its own
/// navigation stack. The mini session bar sits above it, except on Today
/// while the focal block already shows that session.
class AppShell extends ConsumerWidget {
  const AppShell({
    super.key,
    required this.navigationShell,
    this.onToday = false,
  });

  final StatefulNavigationShell navigationShell;

  /// The Today screen itself is showing (not a page pushed over it).
  final bool onToday;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final hideBar = onToday && ref.watch(todayShowsSessionProvider);
    return Scaffold(
      body: FocusOpenListener(
        child: ReminderStartListener(child: navigationShell),
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!hideBar) const MiniSessionBar(),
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
