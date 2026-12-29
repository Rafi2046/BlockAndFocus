import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/error/failure.dart';
import '../../../core/l10n/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_state.dart';
import '../../../core/widgets/result_feedback.dart';
import '../view_models/celebration_controller.dart';
import '../view_models/focus_view_model.dart';
import '../widgets/active_focus_body.dart';
import '../widgets/completion_celebration.dart';
import '../widgets/end_session_sheet.dart';
import '../widgets/finished_focus_body.dart';

/// Full-screen focus view, always in the dark theme (Kaku's rooftop at
/// night) whatever the app theme is. Leaving it never ends the session.
class FocusScreen extends ConsumerWidget {
  const FocusScreen({super.key, required this.sessionId});

  final int sessionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final focus = ref.watch(focusViewModelProvider(sessionId));
    final vm = ref.read(focusViewModelProvider(sessionId).notifier);
    final celebrations = ref.read(celebrationControllerProvider.notifier);
    void close() => Navigator.of(context).maybePop();

    Future<void> end() async {
      if (await confirmEndSession(context) && context.mounted) {
        await runWithFeedback(context, vm.end());
      }
    }

    final scaffold = Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          tooltip: context.l10n.focusClose,
          icon: const Icon(Icons.keyboard_arrow_down_sharp),
          onPressed: close,
        ),
      ),
      body: switch (focus) {
        AsyncData(:final value?) when value.session.isActive => ActiveFocusBody(
          view: value,
          onPause: () => runWithFeedback(context, vm.pause()),
          onResume: () => runWithFeedback(context, vm.resume()),
          onEnd: end,
        ),
        AsyncData(:final value?) => FinishedFocusBody(
          view: value,
          onDone: close,
          celebration: (ring) => CompletionCelebration(
            ring: ring,
            ringSize: FinishedFocusBody.ringSize,
            play: !celebrations.isCelebrated(sessionId),
            onPlayed: () => celebrations.markCelebrated(sessionId),
          ),
        ),
        AsyncData() => const ErrorState(failure: NotFoundFailure()),
        AsyncError(:final error) => ErrorState(failure: failureFrom(error)),
        _ => const LoadingState(),
      },
    );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Theme(data: AppTheme.dark, child: scaffold),
    );
  }
}
