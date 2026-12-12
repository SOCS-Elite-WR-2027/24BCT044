import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants.dart';
import '../message_builder.dart';
import '../models.dart';
import '../state/app_scope.dart';
import '../state/app_state.dart';
import '../widgets/empty_state.dart';
import 'mark_attendance_screen.dart';
import 'message_preview_screen.dart';

class AbsenteesScreen extends StatelessWidget {
  const AbsenteesScreen({super.key});

  Future<void> _copyMessage(BuildContext context, AppState state) async {
    final message = buildAbsenteeMessage(
      settings: state.settings,
      selection: state.selection,
      absentees: state.absenteesInSelection,
    );
    await Clipboard.setData(ClipboardData(text: message));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Message copied to clipboard')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final theme = Theme.of(context);
    final selection = state.selection;
    final absentees = state.absenteesInSelection;
    final groups = state.absenteeGroups;

    if (absentees.isEmpty) {
      return EmptyState(
        icon: Icons.event_available_outlined,
        title: 'No absentees',
        message:
            'Nothing is marked absent for ${selection.sessionLabel.toLowerCase()} on ${selection.dateLabel}.',
        action: FilledButton.icon(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const MarkAttendanceScreen()),
          ),
          icon: const Icon(Icons.fact_check_outlined),
          label: const Text('Mark attendance'),
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Absentee list',
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${selection.dateLabel} \u2022 ${selection.sessionLabel} \u2022 ${selection.year ?? kAllYearsLabel}',
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: theme.colorScheme.errorContainer,
                            foregroundColor: theme.colorScheme.onErrorContainer,
                            child: Text('${absentees.length}'),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '${absentees.length} absent '
                            '${absentees.length == 1 ? 'student' : 'students'}',
                            style: theme.textTheme.bodyLarge,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              for (final group in groups.entries)
                _GroupCard(year: group.key, students: group.value),
            ],
          ),
        ),
        SafeArea(
          top: false,
          minimum: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const MessagePreviewScreen()),
                  ),
                  icon: const Icon(Icons.visibility_outlined),
                  label: const Text('Preview'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _copyMessage(context, state),
                  icon: const Icon(Icons.copy_all_outlined),
                  label: const Text('Copy'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GroupCard extends StatelessWidget {
  const _GroupCard({required this.year, required this.students});

  final String year;
  final List<Student> students;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    year,
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const Spacer(),
                  Text(
                    '${students.length} absent',
                    style: theme.textTheme.labelMedium
                        ?.copyWith(color: theme.colorScheme.error),
                  ),
                ],
              ),
              const Divider(height: 20),
              for (final student in students)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: theme.colorScheme.errorContainer,
                        foregroundColor: theme.colorScheme.onErrorContainer,
                        child: Text(
                          student.name.isNotEmpty ? student.name[0] : '?',
                          style: theme.textTheme.labelMedium,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(student.name, style: theme.textTheme.bodyLarge),
                      ),
                      Text(
                        student.rollNo,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
