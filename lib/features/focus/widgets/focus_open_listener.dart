import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/routes.dart';
import '../view_models/focus_open_requests.dart';

/// Opens a session's focus view when asked to (a notification tap, or a
/// completion still to be celebrated), unless it is already showing. Also
/// handles a request made before this widget was built (a cold start).
class FocusOpenListener extends ConsumerStatefulWidget {
  const FocusOpenListener({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<FocusOpenListener> createState() => _FocusOpenListenerState();
}

class _FocusOpenListenerState extends ConsumerState<FocusOpenListener> {
  @override
  void initState() {
    super.initState();
    ref.listenManual(focusOpenRequestsProvider, (_, request) {
      if (request == null) return;
      // After the frame: navigating during build or initState is not safe.
      WidgetsBinding.instance.addPostFrameCallback((_) => _open(request));
    }, fireImmediately: true);
  }

  void _open(FocusOpenRequest request) {
    if (!mounted) return;
    ref.read(focusOpenRequestsProvider.notifier).consume(request.serial);
    final router = GoRouter.of(context);
    final path = Routes.focus(request.sessionId);
    if (router.routerDelegate.currentConfiguration.uri.path != path) {
      router.push(path);
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
