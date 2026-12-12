import 'package:flutter/material.dart';

import '../constants.dart';
import '../models.dart';
import '../state/app_scope.dart';
import '../state/app_state.dart';
import 'mark_attendance_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onOpenAbsentees});

  final VoidCallback onOpenAbsentees;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final theme = Theme.of(context);
    final total = state.studentsInSelection.length;
    final absentees = state.absenteesInSelection;
    final present = total - absentees.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
      children: [
        _SelectionCard(state: state),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _StatTile(
                label: 'Students',
                value: '$total',
                icon: Icons.groups_outlined,
                color: theme.colorScheme.tertiary,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatTile(
                label: 'Present',
                value: '$present',
                icon: Icons.check_circle_outline,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _StatTile(
                label: 'Absent',
                value: '${absentees.length}',
                icon: Icons.person_off_outlined,
                color: theme.colorScheme.error,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const MarkAttendanceScreen()),
          ),
          icon: const Icon(Icons.fact_check_outlined),
          label: const Text('Mark attendance'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: onOpenAbsentees,
          icon: const Icon(Icons.summarize_outlined),
          label: const Text('View absentee list'),
        ),
        const SizedBox(height: 24),
        Text(
          'Absentees right now',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Card(
          child: Column(
            children: [
              if (absentees.isEmpty)
                const ListTile(
                  leading: Icon(Icons.check_circle_outline),
                  title: Text('No absentees'),
                  subtitle: Text('Everyone is marked present for this session.'),
                )
              else ...[
                for (final student in absentees.take(4))
                  ListTile(
                    dense: true,
                    leading: CircleAvatar(
                      radius: 16,
                      child: Text(student.name.isNotEmpty ? student.name[0] : '?'),
                    ),
                    title: Text(student.name),
                    subtitle: Text('${student.year} \u2022 ${student.rollNo}'),
                    trailing: Text(
                      'Absent',
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
                if (absentees.length > 4)
                  ListTile(
                    dense: true,
                    title: Text('+${absentees.length - 4} more in the absentee list'),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _SelectionCard extends StatelessWidget {
  const _SelectionCard({required this.state});

  final AppState state;

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: state.selection.date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) state.setDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final selection = state.selection;
    final hours = state.settings.hoursPerDay;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_month_outlined, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Text('Date', style: theme.textTheme.titleSmall),
                const Spacer(),
                TextButton.icon(
                  onPressed: () => _pickDate(context),
                  icon: const Icon(Icons.edit_calendar_outlined, size: 18),
                  label: const Text('Change'),
                ),
              ],
            ),
            Text(
              selection.dateLabel,
              style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String?>(
              key: ValueKey('year-${selection.year ?? 'all'}'),
              initialValue: selection.year,
              decoration: const InputDecoration(labelText: 'Year'),
              items: [
                const DropdownMenuItem<String?>(
                  value: null,
                  child: Text(kAllYearsLabel),
                ),
                for (final year in kYears)
                  DropdownMenuItem<String?>(value: year, child: Text(year)),
              ],
              onChanged: state.setYear,
            ),
            const SizedBox(height: 12),
            SegmentedButton<AttendanceType>(
              segments: const [
                ButtonSegment(
                  value: AttendanceType.fullDay,
                  label: Text('Full day'),
                  icon: Icon(Icons.today_outlined),
                ),
                ButtonSegment(
                  value: AttendanceType.hourly,
                  label: Text('Hour wise'),
                  icon: Icon(Icons.schedule_outlined),
                ),
              ],
              selected: {selection.type},
              onSelectionChanged: (value) => state.setType(value.first),
            ),
            if (selection.isHourly) ...[
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                key: ValueKey('hour-$hours-${selection.hour}'),
                initialValue: selection.hour.clamp(1, hours).toInt(),
                decoration: const InputDecoration(labelText: 'Hour'),
                items: [
                  for (var hour = 1; hour <= hours; hour++)
                    DropdownMenuItem(value: hour, child: Text('Hour $hour')),
                ],
                onChanged: (value) {
                  if (value != null) state.setHour(value);
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: color),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
