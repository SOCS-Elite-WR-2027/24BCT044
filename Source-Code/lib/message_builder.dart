import 'package:intl/intl.dart';

import 'constants.dart';
import 'models.dart';

/// Builds the attendance message from the user's template.
///
/// Supported placeholders: {date} {year} {session} {count} {list} {teacher}
String buildAbsenteeMessage({
  required AppSettings settings,
  required AttendanceSelection selection,
  required List<Student> absentees,
}) {
  final list = absentees.isEmpty
      ? 'None'
      : absentees
          .map((s) => '\u2022 ${s.rollNo} - ${s.name} (${s.year})')
          .join('\n');
  final values = <String, String>{
    'date': DateFormat('EEE, dd MMM yyyy').format(selection.date),
    'year': selection.year ?? kAllYearsLabel,
    'session': selection.sessionLabel,
    'count': '${absentees.length}',
    'list': list,
    'teacher': settings.teacherName,
  };
  var message = settings.template;
  values.forEach((key, value) {
    message = message.replaceAll('{$key}', value);
  });
  return message.trim();
}
