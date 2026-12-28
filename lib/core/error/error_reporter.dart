import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Where uncaught errors go. Logs for now; a crash reporter plugs in here.
class ErrorReporter {
  const ErrorReporter();

  void report(Object error, StackTrace? stackTrace, {String? context}) {
    developer.log(
      context ?? 'Uncaught error',
      name: 'goal_app',
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
  }

  /// Routes framework and platform errors to [report]. Call once at startup.
  void install() {
    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      report(details.exception, details.stack, context: 'Flutter framework');
    };
    PlatformDispatcher.instance.onError = (error, stackTrace) {
      report(error, stackTrace, context: 'Platform dispatcher');
      return true;
    };
  }
}

final errorReporterProvider = Provider<ErrorReporter>(
  (ref) => const ErrorReporter(),
);

/// Riverpod 3 retries failed providers automatically. Every screen offers an
/// explicit "Try again" instead, so automatic retry is off.
Duration? noAutomaticRetry(int retryCount, Object error) => null;

/// Logs every provider that fails, so errors inside ViewModels are never
/// silently swallowed by `AsyncValue`.
final class ProviderErrorLogger extends ProviderObserver {
  const ProviderErrorLogger(this._reporter);

  final ErrorReporter _reporter;

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    _reporter.report(
      error,
      stackTrace,
      context: 'Provider ${context.provider.name ?? context.provider}',
    );
  }
}
