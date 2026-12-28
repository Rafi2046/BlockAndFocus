import 'package:material_ui/material_ui.dart';

import '../../../core/error/failure.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_state.dart';
import 'gallery_section.dart';

/// Each screen state in a fixed-height card, as it would fill a screen.
class StatesSection extends StatelessWidget {
  const StatesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GallerySection(
      title: l10n.galleryStates,
      children: [
        const _Frame(child: LoadingState()),
        _Frame(
          child: EmptyState(
            title: l10n.todayEmptyTitle,
            message: l10n.todayEmptyMessage,
            actionLabel: l10n.actionContinue,
            onAction: () {},
          ),
        ),
        _Frame(
          child: ErrorState(failure: const StorageFailure(), onRetry: () {}),
        ),
      ],
    );
  }
}

class _Frame extends StatelessWidget {
  const _Frame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return AppCard(
      padding: EdgeInsets.zero,
      child: SizedBox(
        height: spacing.xxxl * 8,
        width: double.infinity,
        child: child,
      ),
    );
  }
}
