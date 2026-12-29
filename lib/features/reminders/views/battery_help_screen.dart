import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/platform/system_settings.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/hairline_row.dart';
import '../../../core/widgets/loading_state.dart';
import '../view_models/battery_help_view_model.dart';

/// Steps for phones whose battery managers delay or stop reminders: this
/// phone's maker first, then the rest. Buttons open the closest system page
/// and fall back to the app's own settings page.
class BatteryHelpScreen extends ConsumerWidget {
  const BatteryHelpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.batteryTitle)),
      body: switch (ref.watch(batteryHelpProvider)) {
        AsyncData(:final value) => _Steps(help: value),
        AsyncError(:final error) => ErrorState(
          failure: failureFrom(error),
          onRetry: () => ref.invalidate(batteryHelpProvider),
        ),
        _ => const LoadingState(),
      },
    );
  }
}

class _Steps extends ConsumerWidget {
  const _Steps({required this.help});

  final BatteryHelp help;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final mine = help.maker;
    final others = [
      for (final m in PhoneMaker.values)
        if (m != mine && m != PhoneMaker.other) m,
    ];
    return ListView(
      padding: EdgeInsets.all(spacing.screen),
      children: [
        Text(l10n.batteryIntro, style: context.textTheme.bodyLarge),
        SizedBox(height: spacing.lg),
        if (mine != PhoneMaker.other) ...[
          Text(
            l10n.batteryYourPhone(makerName(mine)),
            style: context.textTheme.titleLarge,
          ),
          SizedBox(height: spacing.xs),
          Text(stepsFor(l10n, mine, help.appLabel)),
          SizedBox(height: spacing.md),
          AppButton(
            label: l10n.batteryOpenVendor,
            icon: Icons.open_in_new_sharp,
            onPressed: () => _openVendor(context, ref),
          ),
          SizedBox(height: spacing.lg),
        ],
        Text(l10n.batteryEveryPhone, style: context.textTheme.titleMedium),
        SizedBox(height: spacing.xs),
        Text(l10n.batteryEveryPhoneSteps(help.appLabel)),
        SizedBox(height: spacing.md),
        AppButton(
          label: l10n.batteryOpenApp,
          icon: Icons.open_in_new_sharp,
          variant: AppButtonVariant.secondary,
          onPressed: () => ref
              .read(systemSettingsProvider)
              .openBatteryOptimizationSettings(),
        ),
        SizedBox(height: spacing.lg),
        for (final maker in others)
          HairlineRow(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(makerName(maker), style: context.textTheme.titleMedium),
                Text(stepsFor(l10n, maker, help.appLabel)),
              ],
            ),
          ),
      ],
    );
  }

  Future<void> _openVendor(BuildContext context, WidgetRef ref) async {
    final opened = await ref
        .read(systemSettingsProvider)
        .openVendorBackgroundSettings();
    if (opened || !context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.batteryOpenedFallback)));
  }
}

/// Brand names are the same in every language.
String makerName(PhoneMaker maker) => switch (maker) {
  PhoneMaker.samsung => 'Samsung',
  PhoneMaker.xiaomi => 'Xiaomi · Redmi · POCO',
  PhoneMaker.oppo => 'Oppo · Realme · OnePlus',
  PhoneMaker.vivo => 'Vivo · iQOO',
  PhoneMaker.other => '',
};

String stepsFor(AppLocalizations l10n, PhoneMaker maker, String app) =>
    switch (maker) {
      PhoneMaker.samsung => l10n.batterySamsungSteps(app),
      PhoneMaker.xiaomi => l10n.batteryXiaomiSteps(app),
      PhoneMaker.oppo => l10n.batteryOppoSteps(app),
      PhoneMaker.vivo => l10n.batteryVivoSteps(app),
      PhoneMaker.other => l10n.batteryEveryPhoneSteps(app),
    };
