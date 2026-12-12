import 'package:flutter/material.dart';

import '../constants.dart';
import '../models.dart';
import '../state/app_scope.dart';
import '../state/app_state.dart';
import '../widgets/empty_state.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({super.key});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  String _query = '';
  String? _year;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final students = state.studentsFor(year: _year, query: _query);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: TextField(
            decoration: const InputDecoration(
              hintText: 'Search name or roll number',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              ChoiceChip(
                label: const Text(kAllYearsLabel),
                selected: _year == null,
                onSelected: (_) => setState(() => _year = null),
              ),
              for (final year in kYears)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ChoiceChip(
                    label: Text(year),
                    selected: _year == year,
                    onSelected: (_) => setState(() => _year = year),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: students.isEmpty
              ? EmptyState(
                  icon: Icons.person_search_outlined,
                  title: 'No students found',
                  message: _query.isEmpty
                      ? 'Add a student with the button below.'
                      : 'No match for "$_query".',
                  action: _query.isEmpty
                      ? FilledButton(
                          onPressed: () => showStudentForm(context),
                          child: const Text('Add student'),
                        )
                      : null,
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
                  itemCount: students.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) =>
                      _StudentTile(student: students[index]),
                ),
        ),
      ],
    );
  }
}

class _StudentTile extends StatelessWidget {
  const _StudentTile({required this.student});

  final Student student;

  Future<void> _confirmDelete(BuildContext context, AppState state) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete student?'),
        content: Text(
          '${student.name} will be removed from the roster and from any saved absentee lists.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    state.deleteStudent(student.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${student.name} deleted')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return Card(
      child: ListTile(
        onTap: () => showStudentForm(context, existing: student),
        leading: CircleAvatar(
          child: Text(student.name.isNotEmpty ? student.name[0] : '?'),
        ),
        title: Text(student.name),
        subtitle: Text('${student.year} \u2022 Roll ${student.rollNo}'),
        trailing: PopupMenuButton<String>(
          tooltip: 'Student actions',
          onSelected: (value) {
            if (value == 'edit') showStudentForm(context, existing: student);
            if (value == 'delete') _confirmDelete(context, state);
          },
          itemBuilder: (_) => const [
            PopupMenuItem(value: 'edit', child: Text('Edit')),
            PopupMenuItem(value: 'delete', child: Text('Delete')),
          ],
        ),
      ),
    );
  }
}

Future<void> showStudentForm(BuildContext context, {Student? existing}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(sheetContext).viewInsets.bottom),
      child: _StudentFormSheet(existing: existing),
    ),
  );
}

class _StudentFormSheet extends StatefulWidget {
  const _StudentFormSheet({this.existing});

  final Student? existing;

  @override
  State<_StudentFormSheet> createState() => _StudentFormSheetState();
}

class _StudentFormSheetState extends State<_StudentFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name =
      TextEditingController(text: widget.existing?.name ?? '');
  late final TextEditingController _roll =
      TextEditingController(text: widget.existing?.rollNo ?? '');
  late String _year = widget.existing?.year ?? kYears.first;

  @override
  void dispose() {
    _name.dispose();
    _roll.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final state = AppScope.of(context);
    final draft = Student(
      id: widget.existing?.id ?? '',
      name: _name.text,
      rollNo: _roll.text,
      year: _year,
    );
    if (widget.existing == null) {
      state.addStudent(draft);
    } else {
      state.updateStudent(draft);
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.existing == null ? 'Add student' : 'Edit student',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _name,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(labelText: 'Full name'),
              validator: (value) =>
                  (value ?? '').trim().isEmpty ? 'Enter a name' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _roll,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(labelText: 'Roll number'),
              validator: (value) {
                final roll = (value ?? '').trim();
                if (roll.isEmpty) return 'Enter a roll number';
                final clash = state.students.any(
                  (s) =>
                      s.rollNo.toUpperCase() == roll.toUpperCase() &&
                      s.id != widget.existing?.id,
                );
                return clash ? 'Roll number already used' : null;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _year,
              decoration: const InputDecoration(labelText: 'Year'),
              items: [
                for (final year in kYears)
                  DropdownMenuItem(value: year, child: Text(year)),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _year = value);
              },
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _submit,
              child: Text(widget.existing == null ? 'Add student' : 'Save changes'),
            ),
          ],
        ),
      ),
    );
  }
}
