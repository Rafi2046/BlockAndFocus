import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Phone makers with their own battery managers that delay or stop
/// reminders, and for which the app shows specific steps.
enum PhoneMaker { samsung, xiaomi, oppo, vivo, other }

/// System settings pages and battery status (Android, `MainActivity.kt`).
/// Every page falls back to the app's own settings page.
abstract interface class SystemSettings {
  Future<PhoneMaker> maker();

  /// The name the phone's settings show for this app.
  Future<String> appLabel();

  /// True when Android won't batch our alarms to save battery; null where
  /// it can't be read.
  Future<bool?> isIgnoringBatteryOptimizations();

  Future<void> openNotificationSettings();
  Future<void> openBatteryOptimizationSettings();

  /// Returns false when the vendor page didn't open and the app's settings
  /// page was shown instead.
  Future<bool> openVendorBackgroundSettings();
}

final class ChannelSystemSettings implements SystemSettings {
  const ChannelSystemSettings();

  static const MethodChannel _channel = MethodChannel(
    'goal_app/system_settings',
  );

  bool get _android =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Future<T?> _call<T>(String method) async {
    if (!_android) return null;
    try {
      return await _channel.invokeMethod<T>(method);
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  @override
  Future<PhoneMaker> maker() async =>
      makerFrom(await _call<String>('manufacturer') ?? '');

  static PhoneMaker makerFrom(String manufacturer) =>
      switch (manufacturer.toLowerCase()) {
        'samsung' => PhoneMaker.samsung,
        'xiaomi' || 'redmi' || 'poco' => PhoneMaker.xiaomi,
        'oppo' || 'realme' || 'oneplus' => PhoneMaker.oppo,
        'vivo' || 'iqoo' => PhoneMaker.vivo,
        _ => PhoneMaker.other,
      };

  @override
  Future<String> appLabel() async => await _call<String>('appLabel') ?? '';

  @override
  Future<bool?> isIgnoringBatteryOptimizations() =>
      _call<bool>('isIgnoringBatteryOptimizations');

  @override
  Future<void> openNotificationSettings() =>
      _call<bool>('openNotificationSettings');

  @override
  Future<void> openBatteryOptimizationSettings() =>
      _call<bool>('openBatteryOptimizationSettings');

  @override
  Future<bool> openVendorBackgroundSettings() async =>
      await _call<bool>('openVendorBackgroundSettings') ?? false;
}

/// Overridden with a fake in tests.
final systemSettingsProvider = Provider<SystemSettings>(
  (ref) => const ChannelSystemSettings(),
);
