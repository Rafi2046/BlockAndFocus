import 'dart:async';
import 'dart:isolate';
import 'dart:ui';

import 'package:drift/drift.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';

/// Makes the app notice writes from another connection to the same file,
/// such as a notification action handled in a background isolate. Drift's
/// streams only see writes made through their own connection.
///
/// SQLite's `PRAGMA data_version` changes only when *another* connection
/// commits, so checking it is cheap and has no false positives. Checks run:
/// - at once, when the background handler pings [portName] (same process,
///   so it works even if only the notification shade was pulled down);
/// - on every lifecycle change, and every [pollEvery] while in the
///   foreground, in case a ping is lost.
final class ExternalWriteWatcher {
  ExternalWriteWatcher(this._db);

  static const String portName = 'goal_app.external_write';
  static const Duration pollEvery = Duration(seconds: 2);

  final AppDatabase _db;
  int? _version;
  Timer? _poll;
  ReceivePort? _port;
  AppLifecycleListener? _lifecycle;

  /// Tells the open app, if any, that this isolate wrote to the database.
  static void ping() =>
      IsolateNameServer.lookupPortByName(portName)?.send(null);

  /// Re-runs every Drift stream if another connection wrote since the last
  /// check. Returns whether it did.
  Future<bool> check() async {
    final row = await _db.customSelect('PRAGMA data_version').getSingle();
    final version = row.read<int>('data_version');
    final changed = _version != null && version != _version;
    _version = version;
    if (changed) {
      _db.notifyUpdates({
        for (final table in _db.allTables) TableUpdate.onTable(table),
      });
    }
    return changed;
  }

  /// Starts listening; call [stop] to undo.
  void start() {
    unawaited(check());
    final port = ReceivePort();
    IsolateNameServer.removePortNameMapping(portName);
    IsolateNameServer.registerPortWithName(port.sendPort, portName);
    port.listen((_) => unawaited(check()));
    _port = port;
    _lifecycle = AppLifecycleListener(
      onStateChange: (state) {
        unawaited(check());
        state == AppLifecycleState.resumed ? _startPolling() : _stopPolling();
      },
    );
    _startPolling();
  }

  void _startPolling() {
    _poll?.cancel();
    _poll = Timer.periodic(pollEvery, (_) => unawaited(check()));
  }

  void _stopPolling() {
    _poll?.cancel();
    _poll = null;
  }

  void stop() {
    _stopPolling();
    _lifecycle?.dispose();
    _port?.close();
    IsolateNameServer.removePortNameMapping(portName);
  }
}

/// Kept alive by the app; overridden with a no-op in widget tests.
final externalWriteWatcherProvider = Provider<ExternalWriteWatcher?>((ref) {
  final watcher = ExternalWriteWatcher(ref.watch(appDatabaseProvider))..start();
  ref.onDispose(watcher.stop);
  return watcher;
});
