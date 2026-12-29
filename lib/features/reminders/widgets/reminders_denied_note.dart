import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/kaku/kaku.dart';
import '../view_models/reminder_permissions.dart';

/// Notifications are off: a calm, sleeping Kaku and one way to fix it.
/// Shown where reminders are set, never as a nagging banner elsewhere.
class RemindersDeniedNote extends ConsumerWidget {
  const RemindersDeniedNote({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: spacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Kaku(pose: KakuPose.asleep, size: 56, ledge: true),
          SizedBox(width: spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.remindersDeniedTitle, style: context.textStyles.kaku),
                SizedBox(height: spacing.xs),
                Text(
                  l10n.remindersDeniedBody,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textMuted,
                  ),
                ),
                SizedBox(height: spacing.sm),
                AppButton(
                  label: l10n.settingsOpenSystem,
                  icon: Icons.open_in_new_sharp,
                  variant: AppButtonVariant.secondary,
                  onPressed: () => ref
                      .read(reminderPermissionsProvider.notifier)
                      .openNotificationSettings(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
