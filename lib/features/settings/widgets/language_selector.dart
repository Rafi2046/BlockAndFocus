import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/error/result.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/settings/locale_controller.dart';
import 'save_failed_snack_bar.dart';

/// System, English or Bangla. Uses a language code string as the segment
/// value because "system" is a null [Locale].
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  static const String _system = 'system';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = ref.watch(localeControllerProvider);
    return SegmentedButton<String>(
      showSelectedIcon: false,
      segments: [
        ButtonSegment(value: _system, label: Text(l10n.languageSystem)),
        ButtonSegment(value: 'en', label: Text(l10n.languageEnglish)),
        ButtonSegment(value: 'bn', label: Text(l10n.languageBangla)),
      ],
      selected: {locale?.languageCode ?? _system},
      onSelectionChanged: (selection) async {
        final code = selection.single;
        final result = await ref
            .read(localeControllerProvider.notifier)
            .select(code == _system ? null : Locale(code));
        if (result is Err && context.mounted) showSaveFailedSnackBar(context);
      },
    );
  }
}
