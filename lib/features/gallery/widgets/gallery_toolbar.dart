import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/settings/locale_controller.dart';
import '../../../core/settings/theme_mode_controller.dart';
import '../../../core/theme/theme_context.dart';

/// Dark mode and Bangla drive the real app settings, so the gallery also
/// exercises runtime switching. Large text is local to the gallery.
class GalleryToolbar extends ConsumerWidget {
  const GalleryToolbar({
    super.key,
    required this.largeText,
    required this.onLargeTextChanged,
  });

  final bool largeText;
  final ValueChanged<bool> onLargeTextChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isBangla = Localizations.localeOf(context).languageCode == 'bn';
    return ColoredBox(
      color: context.colors.surfaceMuted,
      child: Wrap(
        alignment: WrapAlignment.center,
        children: [
          _Toggle(
            label: l10n.galleryDarkMode,
            value: isDark,
            onChanged: (dark) => ref
                .read(themeModeControllerProvider.notifier)
                .select(dark ? ThemeMode.dark : ThemeMode.light),
          ),
          _Toggle(
            label: l10n.galleryBangla,
            value: isBangla,
            onChanged: (bangla) => ref
                .read(localeControllerProvider.notifier)
                .select(Locale(bangla ? 'bn' : 'en')),
          ),
          _Toggle(
            label: l10n.galleryLargeText,
            value: largeText,
            onChanged: onLargeTextChanged,
          ),
        ],
      ),
    );
  }
}

class _Toggle extends StatelessWidget {
  const _Toggle({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return MergeSemantics(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: spacing.sm),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: context.textTheme.labelLarge),
            Switch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}
