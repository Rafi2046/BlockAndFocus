import 'package:flutter/services.dart';

/// Bridge to the platform code that actually enforces blocking: usage-access
/// and overlay permissions on Android, Screen Time on iOS.
///
/// Method names here must stay in sync with the handlers registered in
/// `MainActivity.kt` and `AppDelegate.swift`.
class NativeChannel {
  NativeChannel._();

  static final NativeChannel instance = NativeChannel._();

  static const String channelName = 'com.blockandfocus/native';

  static const MethodChannel _channel = MethodChannel(channelName);

  static const String _hasPermission = 'hasPermission';
  static const String _requestPermission = 'requestPermission';
  static const String _startBlocking = 'startBlocking';
  static const String _stopBlocking = 'stopBlocking';

  Future<bool> hasPermission() async {
    final granted = await _channel.invokeMethod<bool>(_hasPermission);
    return granted ?? false;
  }

  Future<void> requestPermission() {
    return _channel.invokeMethod<void>(_requestPermission);
  }

  Future<void> startBlocking({required List<String> packageNames}) {
    return _channel.invokeMethod<void>(_startBlocking, {'packages': packageNames});
  }

  Future<void> stopBlocking() {
    return _channel.invokeMethod<void>(_stopBlocking);
  }
}
