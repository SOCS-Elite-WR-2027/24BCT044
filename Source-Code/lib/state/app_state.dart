import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';
import '../models.dart';
import '../seed.dart';

class AppState extends ChangeNotifier {
  AppState(this._prefs);

  static const _kStudents = 'students';
  static const _kAbsences = 'absences';
  static const _kSettings = 'settings';

  final SharedPreferences _prefs;
  final List<Student> _students = [];
  final Set<String> _absences = {};
  AppSettings _settings = AppSettings.defaults;
  AttendanceSelection _selection = AttendanceSelection(
    date: DateTime.now(),
    year: null,
    type: AttendanceType.fullDay,
    hour: 1,
  );

  List<Student> get students => List.unmodifiable(_students);
  AppSettings get settings => _settings;
  AttendanceSelection get selection => _selection;

  Future<void> load() async {
    final rawSettings = _prefs.getString(_kSettings);
    if (rawSettings != null) {
      try {
        _settings = AppSettings.fromJson(jsonDecode(rawSettings) as Map<String, dynamic>);
      } catch (_) {
        _settings = AppSettings.defaults;
      }
    }

    var seeded = false;
    final rawStudents = _prefs.getString(_kStudents);
    if (rawStudents != null) {
      try {
        _students.addAll(
          (jsonDecode(rawStudents) as List)
              .map((e) => Student.fromJson(e as Map<String, dynamic>)),
        );
      } catch (_) {
        _students.clear();
      }
    }
    if (_students.isEmpty) {
      _students.addAll(seedStudents());
      seeded = true;
    }

    _absences.addAll(_prefs.getStringList(_kAbsences) ?? const <String>[]);
    if (seeded) {
      _absences.addAll(seedAbsenceKeys(DateTime.now()));
      _persistStudents();
      _persistAbsences();
    }
    notifyListeners();
  }

  // ---------------------------------------------------------------- students

  List<Student> studentsFor({String? year, String query = ''}) {
    final q = query.trim().toLowerCase();
    final list = _students.where((s) {
      final matchesYear = year == null || s.year == year;
      final matchesQuery = q.isEmpty ||
          s.name.toLowerCase().contains(q) ||
          s.rollNo.toLowerCase().contains(q);
      return matchesYear && matchesQuery;
    }).toList()
      ..sort((a, b) {
        final yearCompare = _yearRank(a.year).compareTo(_yearRank(b.year));
        return yearCompare != 0 ? yearCompare : a.rollNo.compareTo(b.rollNo);
      });
    return list;
  }

  int _yearRank(String year) {
    final index = kYears.indexOf(year);
    return index == -1 ? kYears.length : index;
  }

  void addStudent(Student draft) {
    final created = Student(
      id: 'stu-${DateTime.now().microsecondsSinceEpoch}',
      name: draft.name.trim(),
      rollNo: draft.rollNo.trim().toUpperCase(),
      year: draft.year,
    );
    _students.add(created);
    _persistStudents();
    notifyListeners();
  }

  void updateStudent(Student updated) {
    final index = _students.indexWhere((s) => s.id == updated.id);
    if (index == -1) return;
    _students[index] = Student(
      id: updated.id,
      name: updated.name.trim(),
      rollNo: updated.rollNo.trim().toUpperCase(),
      year: updated.year,
    );
    _persistStudents();
    notifyListeners();
  }

  void deleteStudent(String id) {
    _students.removeWhere((s) => s.id == id);
    _absences.removeWhere((key) => key.endsWith('#$id'));
    _persistStudents();
    _persistAbsences();
    notifyListeners();
  }

  // -------------------------------------------------------------- attendance

  List<Student> get studentsInSelection =>
      studentsFor(year: _selection.year);

  bool isAbsent(Student student) =>
      _absences.contains(_selection.absenceKey(student.id));

  List<Student> get absenteesInSelection =>
      studentsInSelection.where(isAbsent).toList();

  Map<String, List<Student>> get absenteeGroups {
    final groups = <String, List<Student>>{};
    for (final student in absenteesInSelection) {
      groups.putIfAbsent(student.year, () => []).add(student);
    }
    final ordered = <String, List<Student>>{};
    final extraYears = groups.keys.where((y) => !kYears.contains(y));
    for (final year in [...kYears, ...extraYears]) {
      final group = groups[year];
      if (group != null) ordered[year] = group;
    }
    return ordered;
  }

  void toggleAbsent(Student student) {
    final key = _selection.absenceKey(student.id);
    if (!_absences.remove(key)) _absences.add(key);
    _persistAbsences();
    notifyListeners();
  }

  void saveSession() {
    _persistAbsences();
  }

  // -------------------------------------------------------------- selection

  void setDate(DateTime date) {
    _selection = AttendanceSelection(
      date: DateTime(date.year, date.month, date.day),
      year: _selection.year,
      type: _selection.type,
      hour: _selection.hour,
    );
    notifyListeners();
  }

  void setYear(String? year) {
    _selection = AttendanceSelection(
      date: _selection.date,
      year: year,
      type: _selection.type,
      hour: _selection.hour,
    );
    notifyListeners();
  }

  void setType(AttendanceType type) {
    _selection = AttendanceSelection(
      date: _selection.date,
      year: _selection.year,
      type: type,
      hour: _selection.hour,
    );
    notifyListeners();
  }

  void setHour(int hour) {
    final clamped = hour.clamp(1, _settings.hoursPerDay);
    _selection = AttendanceSelection(
      date: _selection.date,
      year: _selection.year,
      type: _selection.type,
      hour: clamped,
    );
    notifyListeners();
  }

  // --------------------------------------------------------------- settings

  void updateSettings(AppSettings settings) {
    _settings = settings;
    if (_selection.hour > settings.hoursPerDay) {
      _selection = AttendanceSelection(
        date: _selection.date,
        year: _selection.year,
        type: _selection.type,
        hour: settings.hoursPerDay,
      );
    }
    _persistSettings();
    notifyListeners();
  }

  void cycleThemeMode() {
    const order = ['system', 'light', 'dark'];
    final next = order[(order.indexOf(_settings.themeMode) + 1) % order.length];
    updateSettings(_settings.copyWith(themeMode: next));
  }

  void resetData() {
    _students
      ..clear()
      ..addAll(seedStudents());
    _absences
      ..clear()
      ..addAll(seedAbsenceKeys(DateTime.now()));
    _persistStudents();
    _persistAbsences();
    notifyListeners();
  }

  // ------------------------------------------------------------ persistence

  void _persistStudents() {
    _prefs.setString(
      _kStudents,
      jsonEncode([for (final s in _students) s.toJson()]),
    );
  }

  void _persistAbsences() {
    _prefs.setStringList(_kAbsences, _absences.toList());
  }

  void _persistSettings() {
    _prefs.setString(_kSettings, jsonEncode(_settings.toJson()));
  }
}
