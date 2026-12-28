// Fails if a hand-written Dart file exceeds the hard line limit.
//
// Usage: dart run tool/check_file_sizes.dart
import 'dart:io';

const int targetLines = 200;
const int hardLimit = 300;
const List<String> roots = ['lib', 'test', 'tool'];

bool isGenerated(String path) =>
    path.endsWith('.g.dart') ||
    path.endsWith('.freezed.dart') ||
    // Drift's make-migrations output.
    path.endsWith('.steps.dart') ||
    path.contains(
      '${Platform.pathSeparator}generated${Platform.pathSeparator}',
    );

void main() {
  final warnings = <String>[];
  final errors = <String>[];
  var checked = 0;

  for (final root in roots) {
    final dir = Directory(root);
    if (!dir.existsSync()) continue;
    for (final entity in dir.listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      if (isGenerated(entity.path)) continue;
      checked++;
      final lines = entity.readAsLinesSync().length;
      final entry = '${entity.path}: $lines lines';
      if (lines > hardLimit) {
        errors.add(entry);
      } else if (lines > targetLines) {
        warnings.add(entry);
      }
    }
  }

  for (final entry in warnings) {
    stdout.writeln('WARN  over $targetLines  $entry');
  }
  for (final entry in errors) {
    stderr.writeln('FAIL  over $hardLimit  $entry');
  }
  stdout.writeln(
    'Checked $checked files: ${errors.length} over $hardLimit, '
    '${warnings.length} over $targetLines.',
  );
  if (errors.isNotEmpty) exitCode = 1;
}
