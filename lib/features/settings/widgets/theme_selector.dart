import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/error/result.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/settings/theme_mode_controller.dart';
import 'save_failed_snack_bar.dart';

class ThemeSelector extends ConsumerWidget {
  const ThemeSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final mode = ref.watch(themeModeControllerProvider);
    return SegmentedButton<ThemeMode>(
      showSelectedIcon: false,
      segments: [
        ButtonSegment(value: ThemeMode.system, label: Text(l10n.themeSystem)),
        ButtonSegment(value: ThemeMode.light, label: Text(l10n.themeLight)),
        ButtonSegment(value: ThemeMode.dark, label: Text(l10n.themeDark)),
      ],
      selected: {mode},
      onSelectionChanged: (selection) async {
        final result = await ref
            .read(themeModeControllerProvider.notifier)
            .select(selection.single);
        if (result is Err && context.mounted) showSaveFailedSnackBar(context);
      },
    );
  }
}
