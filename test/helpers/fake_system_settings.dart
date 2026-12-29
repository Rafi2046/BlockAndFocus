import 'package:goal_app/core/platform/system_settings.dart';

/// Records which pages were opened.
final class FakeSystemSettings implements SystemSettings {
  FakeSystemSettings({
    this.phone = PhoneMaker.samsung,
    this.unrestricted = false,
    this.vendorPageOpens = true,
  });

  PhoneMaker phone;
  bool? unrestricted;
  bool vendorPageOpens;
  final List<String> opened = [];

  @override
  Future<PhoneMaker> maker() async => phone;

  @override
  Future<String> appLabel() async => 'Lege Thako';

  @override
  Future<bool?> isIgnoringBatteryOptimizations() async => unrestricted;

  @override
  Future<void> openNotificationSettings() async => opened.add('notifications');

  @override
  Future<void> openBatteryOptimizationSettings() async => opened.add('battery');

  @override
  Future<bool> openVendorBackgroundSettings() async {
    opened.add(vendorPageOpens ? 'vendor' : 'app');
    return vendorPageOpens;
  }
}
