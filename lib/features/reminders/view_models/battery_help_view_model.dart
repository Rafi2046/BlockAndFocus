import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/platform/system_settings.dart';

typedef BatteryHelp = ({PhoneMaker maker, String appLabel});

/// Which phone this is, so its steps come first.
final batteryHelpProvider = FutureProvider<BatteryHelp>((ref) async {
  final system = ref.watch(systemSettingsProvider);
  return (maker: await system.maker(), appLabel: await system.appLabel());
});
