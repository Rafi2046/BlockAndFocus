import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../widgets/buttons_section.dart';
import '../widgets/cards_section.dart';
import '../widgets/gallery_toolbar.dart';
import '../widgets/kaku_section.dart';
import '../widgets/progress_section.dart';
import '../widgets/sheet_section.dart';
import '../widgets/states_section.dart';
import '../widgets/streak_section.dart';
import '../widgets/typography_section.dart';

/// Debug-only catalogue of every shared widget and its states. Registered by
/// the router only when `kDebugMode` is true.
class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  bool _largeText = false;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.galleryTitle)),
      body: Column(
        children: [
          GalleryToolbar(
            largeText: _largeText,
            onLargeTextChanged: (value) => setState(() => _largeText = value),
          ),
          Expanded(
            child: MediaQuery(
              data: media.copyWith(
                textScaler: _largeText
                    ? const TextScaler.linear(2)
                    : media.textScaler,
              ),
              child: ListView(
                padding: EdgeInsets.all(context.spacing.screen),
                children: const [
                  KakuSection(),
                  ButtonsSection(),
                  CardsSection(),
                  ProgressSection(),
                  StreakSection(),
                  StatesSection(),
                  TypographySection(),
                  SheetSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
