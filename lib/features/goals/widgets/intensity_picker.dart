import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/hairline_row.dart';
import '../domain/reminder_intensity.dart';

/// Gentle, Normal or Crazy, as rows with a plain-language interval. The
/// selected row shows a check, not color alone.
class IntensityPicker extends StatelessWidget {
  const IntensityPicker({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final ReminderIntensity selected;
  final ValueChanged<ReminderIntensity> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        for (final intensity in ReminderIntensity.values)
          _IntensityRow(
            title: intensityLabel(l10n, intensity),
            body: switch (intensity) {
              ReminderIntensity.gentle => l10n.intensityGentleBody,
              ReminderIntensity.normal => l10n.intensityNormalBody,
              ReminderIntensity.crazy => l10n.intensityCrazyBody,
            },
            selected: intensity == selected,
            onTap: () => onSelected(intensity),
          ),
      ],
    );
  }
}

String intensityLabel(AppLocalizations l10n, ReminderIntensity intensity) =>
    switch (intensity) {
      ReminderIntensity.gentle => l10n.intensityGentle,
      ReminderIntensity.normal => l10n.intensityNormal,
      ReminderIntensity.crazy => l10n.intensityCrazy,
    };

class _IntensityRow extends StatelessWidget {
  const _IntensityRow({
    required this.title,
    required this.body,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String body;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      child: HairlineRow(
        onTap: onTap,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.textTheme.titleMedium),
                  Text(
                    body,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked_sharp
                  : Icons.radio_button_unchecked_sharp,
              color: selected ? colors.textPrimary : colors.outline,
            ),
          ],
        ),
      ),
    );
  }
}
