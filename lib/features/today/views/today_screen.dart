import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';

/// Placeholder until Phase 2 adds goals.
class TodayScreen extends StatelessWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: Center(child: Text(l10n.todayEmptyTitle)),
    );
  }
}
