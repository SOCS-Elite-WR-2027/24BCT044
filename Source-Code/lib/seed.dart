import 'models.dart';

const List<Student> _seed = [
  // FE
  Student(id: 'fe-1', name: 'RITESH KUMAR R', rollNo: 'FE101', year: 'FE'),
  Student(id: 'fe-2', name: 'SARMATHA S', rollNo: 'FE102', year: 'FE'),
  Student(id: 'fe-3', name: 'PRATHIUKSHA E', rollNo: 'FE103', year: 'FE'),
  Student(id: 'fe-4', name: 'KAVINESH S', rollNo: 'FE104', year: 'FE'),
  Student(id: 'fe-5', name: 'SNEKA D', rollNo: 'FE105', year: 'FE'),
  Student(id: 'fe-6', name: 'SHREE M', rollNo: 'FE106', year: 'FE'),
  Student(id: 'fe-7', name: 'SRI DHARSHAN M', rollNo: 'FE107', year: 'FE'),
  // SE
  Student(id: 'se-1', name: 'NALAVARSHINI G K', rollNo: 'SE201', year: 'SE'),
  Student(id: 'se-2', name: 'ANTONY XAVIER ERUTHAYARAJ V', rollNo: 'SE202', year: 'SE'),
  Student(id: 'se-3', name: 'JANANI M', rollNo: 'SE203', year: 'SE'),
  Student(id: 'se-4', name: 'DEVA CHANDIRAN P', rollNo: 'SE204', year: 'SE'),
  Student(id: 'se-5', name: 'MEGAVARSHINI P', rollNo: 'SE205', year: 'SE'),
  Student(id: 'se-6', name: 'RESHMA S', rollNo: 'SE206', year: 'SE'),
  Student(id: 'se-7', name: 'ATHIBA SHREEN RIYAZUDEEN', rollNo: 'SE207', year: 'SE'),
  // TE
  Student(id: 'te-1', name: 'MANIVARMA K J', rollNo: 'TE301', year: 'TE'),
  Student(id: 'te-2', name: 'KEERTHIKHAASREE R', rollNo: 'TE302', year: 'TE'),
  Student(id: 'te-3', name: 'DHARANEESH B N', rollNo: 'TE303', year: 'TE'),
  Student(id: 'te-4', name: 'RAMANESH S', rollNo: 'TE304', year: 'TE'),
  Student(id: 'te-5', name: 'KARTHIKA E', rollNo: 'TE305', year: 'TE'),
  Student(id: 'te-6', name: 'KAVINA M', rollNo: 'TE306', year: 'TE'),
  Student(id: 'te-7', name: 'RITHANYA L', rollNo: 'TE307', year: 'TE'),
  // BE
  Student(id: 'be-1', name: 'RAGUL Y', rollNo: 'BE401', year: 'BE'),
  Student(id: 'be-2', name: 'NITHYASRI D', rollNo: 'BE402', year: 'BE'),
  Student(id: 'be-3', name: 'GOKUL A', rollNo: 'BE403', year: 'BE'),
  Student(id: 'be-4', name: 'KANIHA V S', rollNo: 'BE404', year: 'BE'),
  Student(id: 'be-5', name: 'ITHANYA K', rollNo: 'BE405', year: 'BE'),
  Student(id: 'be-6', name: 'SARAVANAKUMAR S', rollNo: 'BE406', year: 'BE'),
  Student(id: 'be-7', name: 'MANIKANDAN M', rollNo: 'BE407', year: 'BE'),
];

List<Student> seedStudents() => List<Student>.of(_seed);

/// A few absentees for today so the first run (and screenshots) show real data.
List<String> seedAbsenceKeys(DateTime date) {
  const absentees = ['fe-2', 'fe-4', 'se-1'];
  final selection = AttendanceSelection(
    date: date,
    year: null,
    type: AttendanceType.fullDay,
    hour: 1,
  );
  return [for (final id in absentees) selection.absenceKey(id)];
}
