import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';

/// Shown above the cards once every goal scheduled today is complete.
class AllDoneBanner extends StatelessWidget {
  const AllDoneBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return Semantics(
      liveRegion: true,
      child: AppCard(
        child: Row(
          children: [
            Icon(
              Icons.celebration_rounded,
              color: colors.streakInk,
              size: context.spacing.xxl,
            ),
            SizedBox(width: context.spacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.todayAllDoneTitle,
                    style: context.textTheme.titleLarge,
                  ),
                  Text(
                    l10n.todayAllDoneMessage,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
