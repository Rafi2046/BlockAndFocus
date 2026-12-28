import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';

/// Placeholder until Phase 5 adds streaks.
class StreakScreen extends StatelessWidget {
  const StreakScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navStreak)),
      body: Center(child: Text(l10n.streakEmptyTitle)),
    );
  }
}
