import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../domain/goal_draft.dart';

/// The goal name. Counts visible characters, so Bangla conjuncts count once.
/// Syncs from [value] when it changes outside typing (e.g. a preset).
class TitleField extends StatefulWidget {
  const TitleField({
    super.key,
    required this.value,
    required this.onChanged,
    required this.hasError,
  });

  final String value;
  final ValueChanged<String> onChanged;
  final bool hasError;

  @override
  State<TitleField> createState() => _TitleFieldState();
}

class _TitleFieldState extends State<TitleField> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.value,
  );

  @override
  void didUpdateWidget(TitleField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) _controller.text = widget.value;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      textCapitalization: TextCapitalization.sentences,
      maxLength: GoalDraft.titleMaxLength,
      decoration: InputDecoration(
        hintText: l10n.fieldTitleHint,
        // The error text itself is shown by the section, with an icon.
        error: widget.hasError ? const SizedBox.shrink() : null,
      ),
      buildCounter: (
        context, {
        required currentLength,
        required isFocused,
        maxLength,
      }) => Text(l10n.titleCounter(currentLength, GoalDraft.titleMaxLength)),
    );
  }
}
