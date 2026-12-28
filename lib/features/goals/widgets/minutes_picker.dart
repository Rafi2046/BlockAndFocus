import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../domain/goal_draft.dart';

/// Quick minute chips plus a "Custom" number field.
class MinutesPicker extends StatefulWidget {
  const MinutesPicker({
    super.key,
    required this.minutes,
    required this.custom,
    required this.onQuick,
    required this.onCustom,
    required this.onCustomChanged,
  });

  final int? minutes;
  final bool custom;
  final ValueChanged<int> onQuick;
  final VoidCallback onCustom;
  final ValueChanged<String> onCustomChanged;

  @override
  State<MinutesPicker> createState() => _MinutesPickerState();
}

class _MinutesPickerState extends State<MinutesPicker> {
  late final TextEditingController _controller = TextEditingController(
    text: widget.minutes?.toString() ?? '',
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: spacing.sm,
          runSpacing: spacing.sm,
          children: [
            for (final value in GoalDraft.quickMinutes)
              ChoiceChip(
                label: Text(l10n.goalMinutes(value)),
                selected: !widget.custom && widget.minutes == value,
                onSelected: (_) {
                  _controller.text = '$value';
                  widget.onQuick(value);
                },
              ),
            ChoiceChip(
              label: Text(l10n.minutesCustom),
              selected: widget.custom,
              onSelected: (_) => widget.onCustom(),
            ),
          ],
        ),
        if (widget.custom) ...[
          SizedBox(height: spacing.md),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(3),
            ],
            onChanged: widget.onCustomChanged,
            decoration: InputDecoration(labelText: l10n.minutesCustomLabel),
          ),
        ],
      ],
    );
  }
}
