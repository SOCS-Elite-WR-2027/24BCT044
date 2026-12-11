# Implementation Plan — Absentees List – Attendance Message Generator

## 1. Goal
Build an offline-first Flutter mobile application (**Absentees List – Attendance Message Generator**) that helps teachers quickly organize daily student absentees by **date**, **year**, **attendance type**, and **hour**, search and select students without manual errors, generate formatted absentee messages ready to copy/share, and save daily attendance records locally.

---

## 2. Screens & Navigation

### Bottom Navigation Destinations (4 Tabs)
1. **Mark** (`MarkAttendanceScreen`) — Select Date, Year, Attendance Type, and Hour(s); search, sort, filter, and tap students to mark them absent with a live counter and quick jump to Message preview.
2. **Message** (`MessagePreviewScreen`) — Preview the generated absentee message, switch formatting styles (Detailed / Compact / Roll Numbers Only), add optional Subject/Remarks, copy to clipboard, and save the record.
3. **History** (`HistoryScreen`) — View saved daily absentee records offline, filter by Year or Attendance Type, copy past messages, reload a record for editing, or delete entries.
4. **Students** (`RosterScreen`) — Search and manage the student roster (add, edit, delete students by Year/Section, or reset to sample roster).

### Secondary / Modal Screens
- **Settings** (`SettingsScreen`, opened from the AppBar settings action) — Configure theme mode (`System` / `Light` / `Dark`), default Year, default Attendance Type, default message format, and institution/department header.

---

## 3. Data Model & Local Persistence (Offline-First)

### Core Models (`lib/models/`)
- `Student`: `id`, `rollNumber`, `name`, `year` (`1st Year`–`4th Year`), `section` (e.g., `A`, `B`).
- `AttendanceType` (enum): `theory` (`Theory`), `lab` (`Lab / Practical`), `tutorial` (`Tutorial`), `exam` (`Exam / Assessment`).
- `MessageFormat` (enum): `detailed` (`Detailed List`), `compact` (`Compact Summary`), `rollOnly` (`Roll Numbers Only`).
- `AttendanceSession`: `id`, `date` (`DateTime`), `year`, `attendanceType`, `hours` (`List<int>`, e.g., `[1]` or `[3, 4]`), `subject`, `remarks`, `absentStudentIds` (`List<String>`), `totalStrength` (`int`), `createdAt`.
- `AppSettings`: `themeMode` (`system`/`light`/`dark`), `defaultYear`, `defaultType`, `defaultFormat`, `departmentHeader`.

### Persistence Approach
- **Offline-first JSON persistence** using `shared_preferences` (compatible with both Android and Web preview without native SQLite setup issues) wrapped in `LocalStorageService` (`lib/services/local_storage_service.dart`).
- Persists:
  1. Custom/edited student roster (falls back to seeded default roster on first launch).
  2. Saved `AttendanceSession` history list.
  3. `AppSettings` preferences.
- All state is managed cleanly via `ChangeNotifier` controllers (`AttendanceController`, `HistoryController`, `RosterController`, `SettingsController`) injected at the app root.

---

## 4. Theme & Folder Structure

### Material 3 Theme (`lib/theme/app_theme.dart`)
- Material 3 (`useMaterial3: true`) with an academic indigo/teal `ColorScheme.fromSeed(seedColor: Color(0xFF1E5AA8))` for both **Light** and **Dark** themes.
- Consistent card radius (`12`), clear absent/present status chips, accessible contrast ratios, and responsive spacing for mobile viewports and desktop/web preview.

### Planned `Source-Code/lib/` Structure
```text
Source-Code/lib/
├── main.dart
├── app.dart
├── data/
│   └── seed_students.dart
├── models/
│   ├── app_settings.dart
│   ├── attendance_enums.dart
│   ├── attendance_session.dart
│   └── student.dart
├── services/
│   ├── local_storage_service.dart
│   └── message_generator.dart
├── state/
│   ├── attendance_controller.dart
│   ├── history_controller.dart
│   ├── roster_controller.dart
│   └── settings_controller.dart
├── theme/
│   └── app_theme.dart
├── screens/
│   ├── home_shell.dart
│   ├── mark_attendance_screen.dart
│   ├── message_preview_screen.dart
│   ├── history_screen.dart
│   ├── roster_screen.dart
│   └── settings_screen.dart
└── widgets/
    ├── session_header_card.dart
    ├── student_tile.dart
    └── empty_state_view.dart
```

---

## 5. Milestones, Commits & Screenshots

| Milestone | Increments | What It Delivers | Verification | Screenshot |
|---|---|---|---|---|
| **Scaffold** | Step 3 | `flutter create .`, `lib/` skeleton, Material 3 theme shell, `pubspec.yaml` | `flutter analyze`, `flutter test` | — |
| **M1** | M1 | Models, enums, seeded student roster (across 4 years), basic Mark shell | `flutter analyze`, `flutter test` | — |
| **M2** | M2a, M2b | Search & sort logic + Date/Year/Type/Hour selectors & student list UI | `flutter analyze`, `flutter test` | `01-attendance-mark.png` |
| **M3** | M3a, M3b | Filter logic (Year, Selected-only) + Bulk Select All / Clear / Summary bar UI | `flutter analyze`, `flutter test` | `02-filtered-selection.png` |
| **M4** | M4a, M4b | Message generator service (3 formats) + Preview, Subject/Remarks & Copy UI | `flutter analyze`, `flutter test` | `03-message-preview.png` |
| **M5** | M5a, M5b | Offline persistence (`shared_preferences`) + History screen (filter/reload/delete) | `flutter analyze`, `flutter test` | `04-history-records.png` |
| **M6** | M6a, M6b, M6c | Roster CRUD UI, Settings screen, Dark theme & accessibility polish | `flutter analyze`, `flutter test` | `05-student-roster.png`, `06-dark-theme-settings.png` |
| **Docs & Release** | Docs, Step 5 | Update `Source-Code/README.md`, build release `.apk` & `.aab`, keylogger check | `flutter analyze`, `flutter test`, release builds | — |

---

## 6. Risks & Open Questions
- **Package resolution in sandbox**: Running `flutter` commands on Windows requires `BypassSandbox` when accessing the Flutter SDK cache (`C:\src\flutter`) and pub cache.
- **Android SDK / `adb`**: `adb` was not found on `PATH` during the initial audit; if no Android device/emulator is connected, web-server preview (`flutter run -d web-server --web-port=8080`) will be used for visual inspection/screenshots while `flutter build apk --release` and `flutter build appbundle --release` produce Android release binaries.
- **Default Roster Scope**: Seeded with realistic sample students across `1st Year` through `4th Year` (Sections A & B) with roll numbers, immediately editable in the Students tab.
