import 'package:absentees_list/models.dart';
import 'package:absentees_list/seed.dart';
import 'package:absentees_list/state/app_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<AppState> _freshState() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final state = AppState(prefs);
  await state.load();
  return state;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('first run seeds the roster and demo absences', () async {
    final state = await _freshState();

    expect(state.students.length, 28);
    expect(state.absenteesInSelection.length, 3);
    expect(state.absenteeGroups.keys, containsAll(['FE', 'SE']));
  });

  test('toggling a student persists across reloads', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final first = AppState(prefs);
    await first.load();

    final student = first.students.firstWhere((s) => s.rollNo == 'TE301');
    expect(first.isAbsent(student), isFalse);
    first.toggleAbsent(student);
    expect(first.isAbsent(student), isTrue);

    final reloaded = AppState(prefs);
    await reloaded.load();
    expect(
      reloaded.isAbsent(reloaded.students.firstWhere((s) => s.id == student.id)),
      isTrue,
    );

    first.toggleAbsent(student);
    expect(first.isAbsent(student), isFalse);
  });

  test('hourly sessions do not share absences with full-day', () async {
    final state = await _freshState();
    final student = state.students.first;

    state.setType(AttendanceType.hourly);
    state.setHour(2);
    state.toggleAbsent(student);

    expect(state.isAbsent(student), isTrue);
    state.setType(AttendanceType.fullDay);
    expect(state.isAbsent(student), isFalse);
  });

  test('deleting a student removes their saved absences', () async {
    final state = await _freshState();
    final absent = state.absenteesInSelection.first;

    state.deleteStudent(absent.id);

    expect(state.students.any((s) => s.id == absent.id), isFalse);
    expect(state.absenteesInSelection.any((s) => s.id == absent.id), isFalse);
  });

  test('student validation helpers keep the roster consistent', () {
    final seeded = seedStudents();
    expect(seeded.map((s) => s.rollNo).toSet().length, seeded.length);
  });
}
