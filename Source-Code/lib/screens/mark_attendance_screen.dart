import 'package:flutter/material.dart';

import '../constants.dart';
import '../models.dart';
import '../state/app_scope.dart';
import '../widgets/empty_state.dart';

class MarkAttendanceScreen extends StatefulWidget {
  const MarkAttendanceScreen({super.key});

  @override
  State<MarkAttendanceScreen> createState() => _MarkAttendanceScreenState();
}

class _MarkAttendanceScreenState extends State<MarkAttendanceScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final theme = Theme.of(context);
    final selection = state.selection;
    final students = state.studentsFor(year: selection.year, query: _query);
    final absentCount = state.absenteesInSelection.length;
    final total = state.studentsInSelection.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Mark attendance')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(selection.dateLabel, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 2),
                      Text(
                        '${selection.sessionLabel} \u2022 ${selection.year ?? kAllYearsLabel} \u2022 $total students',
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.errorContainer,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$absentCount absent',
                    style: theme.textTheme.labelLarge
                        ?.copyWith(color: theme.colorScheme.onErrorContainer),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search to find a student',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: students.isEmpty
                ? const EmptyState(
                    icon: Icons.person_search_outlined,
                    title: 'No students',
                    message: 'Nothing matches this search or year.',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: students.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) =>
                        _AttendanceTile(student: students[index]),
                  ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: FilledButton.icon(
          onPressed: () {
            state.saveSession();
            final messenger = ScaffoldMessenger.of(context);
            Navigator.of(context).pop();
            messenger.showSnackBar(
              SnackBar(
                content: Text(
                  'Attendance saved for ${selection.sessionLabel.toLowerCase()}',
                ),
              ),
            );
          },
          icon: const Icon(Icons.save_outlined),
          label: const Text('Save attendance'),
        ),
      ),
    );
  }
}

class _AttendanceTile extends StatelessWidget {
  const _AttendanceTile({required this.student});

  final Student student;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final theme = Theme.of(context);
    final absent = state.isAbsent(student);
    return Card(
      child: SwitchListTile(
        value: absent,
        onChanged: (_) => state.toggleAbsent(student),
        secondary: CircleAvatar(
          radius: 22,
          backgroundColor:
              absent ? theme.colorScheme.errorContainer : theme.colorScheme.primaryContainer,
          foregroundColor:
              absent ? theme.colorScheme.onErrorContainer : theme.colorScheme.onPrimaryContainer,
          child: Text(student.rollNo, style: const TextStyle(fontSize: 10)),
        ),
        title: Text(student.name),
        subtitle: Text(
          '${student.year} \u2022 ${absent ? 'Absent' : 'Present'}',
          style: TextStyle(
            color: absent ? theme.colorScheme.error : theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
