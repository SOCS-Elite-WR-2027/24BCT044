import 'package:absentees_list/message_builder.dart';
import 'package:absentees_list/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const studentA = Student(id: 'a', name: 'RON', rollNo: 'FE101', year: 'FE');
  const studentB = Student(id: 'b', name: 'PRIYA', rollNo: 'SE201', year: 'SE');
  final selection = AttendanceSelection(
    date: DateTime(2026, 12, 12),
    year: null,
    type: AttendanceType.fullDay,
    hour: 1,
  );

  test('fills every placeholder', () {
    final message = buildAbsenteeMessage(
      settings: AppSettings.defaults,
      selection: selection,
      absentees: const [studentA, studentB],
    );

    expect(message, contains('Sat, 12 Dec 2026'));
    expect(message, contains('All years'));
    expect(message, contains('Full day'));
    expect(message, contains('Absent (2):'));
    expect(message, contains('FE101 - RON (FE)'));
    expect(message, contains('SE201 - PRIYA (SE)'));
    expect(message, contains('- Class Teacher'));
    expect(message, isNot(contains('{')));
  });

  test('empty absence list renders None', () {
    final message = buildAbsenteeMessage(
      settings: AppSettings.defaults,
      selection: selection,
      absentees: const [],
    );

    expect(message, contains('Absent (0):'));
    expect(message, contains('None'));
  });

  test('custom template and year filter are respected', () {
    final settings = AppSettings.defaults.copyWith(
      teacherName: 'Ms. Kavya',
      template: '{teacher}|{year}|{session}|{count}',
    );
    final filtered = AttendanceSelection(
      date: DateTime(2026, 12, 12),
      year: 'SE',
      type: AttendanceType.hourly,
      hour: 3,
    );

    final message = buildAbsenteeMessage(
      settings: settings,
      selection: filtered,
      absentees: const [studentB],
    );

    expect(message, 'Ms. Kavya|SE|Hour 3|1');
  });
}
