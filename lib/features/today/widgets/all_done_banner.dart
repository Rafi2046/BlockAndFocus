import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/kaku/kaku.dart';

/// Replaces the focal block once every goal scheduled today is complete:
/// Kaku falls asleep and promises to leave you alone.
class AllDoneBanner extends StatelessWidget {
  const AllDoneBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    return Semantics(
      liveRegion: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.todayAllDoneTitle, style: context.textStyles.hero),
                Text(
                  l10n.todayAllDoneMessage,
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: context.colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: spacing.sm),
          const Kaku(pose: KakuPose.asleep, size: 96, ledge: true),
        ],
      ),
    );
  }
}
