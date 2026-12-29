import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_context.dart';
import '../domain/planned_reminder.dart';
import '../view_models/reminder_debug_view_model.dart';

// Debug builds only: developer text, deliberately not localized.

final DateFormat _time = DateFormat('EEE d MMM HH:mm');

String debugTime(DateTime? at) => at == null ? '—' : _time.format(at.toLocal());

/// One "label: value" line.
class DebugLine extends StatelessWidget {
  const DebugLine(this.label, this.value, {super.key, this.warn = false});

  final String label;
  final String value;
  final bool warn;

  @override
  Widget build(BuildContext context) {
    final style = context.textTheme.bodyMedium;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: context.spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: context.spacing.xxxl * 3,
            child: Text(
              label,
              style: style?.copyWith(color: context.colors.textMuted),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: warn
                  ? style?.copyWith(color: context.colors.dangerInk)
                  : style,
            ),
          ),
        ],
      ),
    );
  }
}

/// The state the planner read, and what happened last.
class DebugStatus extends StatelessWidget {
  const DebugStatus({super.key, required this.report});

  final ReminderDebugReport report;

  @override
  Widget build(BuildContext context) {
    final s = report.snapshot.settings;
    final p = report.permissions;
    String hm(int m) =>
        '${(m ~/ 60).toString().padLeft(2, '0')}:'
        '${(m % 60).toString().padLeft(2, '0')}';
    final fired = report.lastFired;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DebugLine('Now', debugTime(report.now)),
        DebugLine(
          'Notifications',
          '${p?.notifications ?? '?'}',
          warn: p?.notifications == false,
        ),
        DebugLine('Exact alarms', '${p?.exact ?? '?'}'),
        DebugLine(
          'Battery unrestricted',
          '${p?.batteryUnrestricted ?? '?'}',
          warn: p?.batteryUnrestricted == false,
        ),
        DebugLine('Master', '${s.masterEnabled}', warn: !s.masterEnabled),
        DebugLine(
          'Quiet hours',
          '${hm(s.quietHours.start)}–${hm(s.quietHours.end)}',
        ),
        DebugLine('Snoozed until', debugTime(s.snoozedUntil)),
        DebugLine('Muted today', '${report.snapshot.mutedToday.toList()}'),
        DebugLine('Locale', s.localeTag ?? 'device'),
        DebugLine(
          'Session',
          '${report.snapshot.session?.goalId ?? '—'} '
              '${report.snapshot.session?.running == true ? 'running' : ''}',
        ),
        DebugLine('Last planned', debugTime(report.lastPlannedAt)),
        DebugLine(
          'Last fired',
          fired == null
              ? '—'
              : '${debugTime(fired.firesAt)} · ${fired.lineId} · '
                    'goal ${fired.leadGoalId} (derived: Android does not '
                    'report delivery)',
        ),
        DebugLine(
          'Last action',
          '${report.lastAction ?? '—'} · ${debugTime(report.lastActionAt)}',
        ),
        DebugLine(
          'Plugin pending',
          '${report.pendingIds.length} · plan ${report.plan.length} · '
              'budget ${report.budget}',
        ),
        if (report.missing.isNotEmpty || report.extra.isNotEmpty)
          DebugLine(
            'Mismatch',
            'missing ${report.missing.length}, extra ${report.extra.length}: '
                're-plan to fix',
            warn: true,
          ),
      ],
    );
  }
}

/// One planned reminder.
class DebugPlanRow extends StatelessWidget {
  const DebugPlanRow({super.key, required this.reminder, required this.titles});

  final PlannedReminder reminder;
  final Map<int, String> titles;

  @override
  Widget build(BuildContext context) {
    final r = reminder;
    final others = r.otherGoalIds.isEmpty ? '' : ' +${r.otherGoalIds.length}';
    return DebugLine(
      DateFormat('EEE HH:mm').format(r.at.toLocal()),
      '${r.tone.name}.${r.line + 1} · ${titles[r.leadGoalId]}$others · '
      '${r.minutesLeft} min · day ${r.dayNumber}',
    );
  }
}
