import 'package:intl/intl.dart';

enum AttendanceType { fullDay, hourly }

extension AttendanceTypeX on AttendanceType {
  String get label => this == AttendanceType.fullDay ? 'Full day' : 'Hour wise';
}

class Student {
  const Student({
    required this.id,
    required this.name,
    required this.rollNo,
    required this.year,
  });

  final String id;
  final String name;
  final String rollNo;
  final String year;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'rollNo': rollNo,
        'year': year,
      };

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        id: json['id'] as String,
        name: json['name'] as String,
        rollNo: json['rollNo'] as String,
        year: json['year'] as String,
      );
}

/// Date + attendance type + hour. The year is a view filter.
class AttendanceSelection {
  const AttendanceSelection({
    required this.date,
    required this.year,
    required this.type,
    required this.hour,
  });

  final DateTime date;
  final String? year;
  final AttendanceType type;
  final int hour;

  bool get isHourly => type == AttendanceType.hourly;

  String get sessionLabel => isHourly ? 'Hour $hour' : 'Full day';

  String get dateLabel => DateFormat('EEE, dd MMM yyyy').format(date);

  String get storageKey {
    final day = DateFormat('yyyy-MM-dd').format(date);
    return isHourly ? '$day|hour$hour' : '$day|full';
  }

  String absenceKey(String studentId) => '$storageKey#$studentId';
}

const String defaultTemplate = '''Absentee List
Date: {date}
Year: {year}
Session: {session}
Absent ({count}):
{list}

- {teacher}''';

class AppSettings {
  const AppSettings({
    required this.teacherName,
    required this.hoursPerDay,
    required this.template,
    required this.themeMode,
  });

  final String teacherName;
  final int hoursPerDay;
  final String template;
  final String themeMode;

  static const AppSettings defaults = AppSettings(
    teacherName: 'Class Teacher',
    hoursPerDay: 8,
    template: defaultTemplate,
    themeMode: 'system',
  );

  AppSettings copyWith({
    String? teacherName,
    int? hoursPerDay,
    String? template,
    String? themeMode,
  }) =>
      AppSettings(
        teacherName: teacherName ?? this.teacherName,
        hoursPerDay: hoursPerDay ?? this.hoursPerDay,
        template: template ?? this.template,
        themeMode: themeMode ?? this.themeMode,
      );

  Map<String, dynamic> toJson() => {
        'teacherName': teacherName,
        'hoursPerDay': hoursPerDay,
        'template': template,
        'themeMode': themeMode,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
        teacherName: json['teacherName'] as String? ?? defaults.teacherName,
        hoursPerDay: (json['hoursPerDay'] as num?)?.toInt() ?? defaults.hoursPerDay,
        template: json['template'] as String? ?? defaults.template,
        themeMode: json['themeMode'] as String? ?? defaults.themeMode,
      );
}
