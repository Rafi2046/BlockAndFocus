import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../focus/widgets/start_focus.dart';
import '../view_models/reminder_taps.dart';

/// Starts the goal's focus session when "শুরু করি" was tapped on a
/// reminder, through the same flow as the Start button (permission,
/// conflict with another session, recovery).
class ReminderStartListener extends ConsumerStatefulWidget {
  const ReminderStartListener({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<ReminderStartListener> createState() =>
      _ReminderStartListenerState();
}

class _ReminderStartListenerState extends ConsumerState<ReminderStartListener> {
  @override
  void initState() {
    super.initState();
    ref.listenManual(reminderTapsProvider, (_, request) {
      if (request == null) return;
      WidgetsBinding.instance.addPostFrameCallback((_) => _start(request));
    }, fireImmediately: true);
  }

  void _start(ReminderStartRequest request) {
    if (!mounted) return;
    ref.read(reminderTapsProvider.notifier).consume(request.serial);
    startFocus(context, ref, request.goalId);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
