import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../view_models/precise_alerts.dart';

/// Offers exact end-of-session alerts while they aren't allowed. Hidden
/// once allowed, while checking, and where there is nothing to allow.
class PreciseAlertsTile extends ConsumerWidget {
  const PreciseAlertsTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offer = ref.watch(preciseAlertsProvider).value ?? false;
    if (!offer) return const SizedBox.shrink();
    final l10n = context.l10n;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.alarm_on_outlined),
      title: Text(l10n.settingsPreciseAlerts),
      subtitle: Text(l10n.settingsPreciseAlertsBody),
      trailing: const Icon(Icons.open_in_new_rounded),
      onTap: () =>
          ref.read(preciseAlertsProvider.notifier).openSystemSettings(),
    );
  }
}
