import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/empty_state.dart';

/// Placeholder until Phase 5 adds streaks.
class StreakScreen extends StatelessWidget {
  const StreakScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navStreak)),
      body: EmptyState(
        icon: Icons.local_fire_department_outlined,
        title: l10n.streakEmptyTitle,
        message: l10n.streakEmptyMessage,
      ),
    );
  }
}
