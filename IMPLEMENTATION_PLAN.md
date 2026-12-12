# Implementation Plan — Absentees List (Attendance Message Generator)

## 1. Goal

**Statement.** Manually preparing daily student absentee lists is time-consuming and error-prone.
Teachers need a simple way to organize absentees by **date, year, attendance type and hour**.

**Outcome.** A teacher picks a date, year, attendance type (full day or a specific hour), and hour;
searches/selects students; marks absentees; and gets a ready-to-send absentee list **plus a message**
they can paste into WhatsApp/SMS. Everything works offline and survives an app restart.

**Non-goals.** No login, no server, no parent accounts, no timetable engine, no analytics.

---

## 2. Screens and navigation

Bottom navigation (4 items, Material 3 `NavigationBar`):

| # | Tab | Screen | Purpose |
|---|---|---|---|
| 1 | Home | `DashboardScreen` | Date + year + attendance type + hour selectors, today's counters, absentees shortcut, recent sessions |
| 2 | Students | `StudentsScreen` | Searchable student roster; add / edit / delete (`StudentFormScreen`) |
| 3 | Absentees | `AbsenteeListScreen` | Generated list for the current selection, grouped by year, copy/share message |
| 4 | Settings | `SettingsScreen` | Theme mode, teacher/class label, hour count, message template, demo-data reset |

Pushed screens (not tabs):

- `MarkAttendanceScreen` — roster for the current date/type/hour, tap to flip present↔absent, live summary, Save.
- `MessagePreviewScreen` — editable generated message, placeholder help, Copy / Share.
- `StudentFormScreen` — create/edit student with validation.

Flow: Home → configure selection → **Mark attendance** → Save → **View absentee list** → **Message preview** → Copy/Share.

---

## 3. Data model and persistence (offline-first)

```text
Student            id, name, rollNo, year, phone?, active
AttendanceRecord   id, date (yyyy-MM-dd), type (fullDay|hourly), hour?, studentId, status
                   (present|absent), updatedAt
AttendanceSession  date + type + hour  -> derived from records, never null-saved
AppSettings        themeMode, teacherName, className, hoursPerDay, messageTemplate,
                   demoSeeded
```

- **Storage:** `shared_preferences` via a thin `LocalStore` (keys → JSON strings). Works on web
  (localStorage) and Android (SharedPreferences), so the Chrome screenshots and the phone APK share
  one code path.
- **Repositories** (`StudentRepository`, `AttendanceRepository`, `SettingsRepository`) own all
  read/write; UI never touches `LocalStore` directly → swapping to `sqflite`/`drift` later is a
  one-layer change.
- **Identity rules:** attendance is keyed by `(date, type, hour, studentId)` — re-opening a session
  edits the same rows, so no duplicates. Default state for unmarked students is *present*; only
  explicit absences are stored.
- **Seeding:** first launch writes ~24 demo students across FE/SE/TE/BE so the app is usable and
  screenshottable immediately. Reset available in Settings.

---

## 4. Theme and file structure

**Theme:** Material 3, `ColorScheme.fromSeed` (indigo seed), light **and** dark,
`themeMode` persisted, one `AppTheme` file, shared card/input styling, 4.5:1 text contrast.

```text
Source-Code/
  lib/
    main.dart                      bootstrap + providers
    app.dart                       MaterialApp, themes, router
    core/
      constants.dart               years, hours, seed color, storage keys
      date_x.dart                  date formatting / ISO helpers
      theme/app_theme.dart
    data/
      local/local_store.dart       shared_preferences JSON wrapper
      models/student.dart
      models/attendance_record.dart
      models/attendance_selection.dart
      models/absentee_report.dart
      models/app_settings.dart
      repositories/student_repository.dart
      repositories/attendance_repository.dart
      repositories/settings_repository.dart
      seed/seed_data.dart
    state/
      app_scope.dart               InheritedNotifier wiring
      attendance_controller.dart   selection + session state
      students_controller.dart
      settings_controller.dart
    features/
      dashboard/dashboard_screen.dart
      dashboard/widgets/selection_card.dart
      dashboard/widgets/stat_tiles.dart
      students/students_screen.dart
      students/student_form_screen.dart
      students/widgets/student_tile.dart
      attendance/mark_attendance_screen.dart
      attendance/widgets/attendance_tile.dart
      absentees/absentee_list_screen.dart
      absentees/widgets/absentee_group_card.dart
      message/message_preview_screen.dart
      settings/settings_screen.dart
    shared/
      widgets/empty_state.dart
      widgets/section_header.dart
      widgets/labeled_dropdown.dart
    utils/message_builder.dart    template placeholders -> message text
  test/
    models_test.dart
    repository_test.dart
    message_builder_test.dart
    widget_smoke_test.dart
```

---

## 5. Milestones (each one working + commit-ready)

| Milestone | What it delivers | Screenshot |
|---|---|---|
| **M1 — Foundation** | `flutter create` (android, web), M3 light/dark theme, `NavigationBar` shell with 4 real-but-empty tabs, models + repositories + seed data, unit tests, `flutter analyze`/`test` green | `01-app-shell.png` |
| **M2 — Student roster** | M2a: `StudentsScreen` list, live search, year filter chips, empty state, persistence. M2b: `StudentFormScreen` add/edit/delete with validation + undo snackbar | `02-students.png` |
| **M3 — Dashboard & selection** | Date picker, year dropdown, attendance type segmented control, hour dropdown (disabled for full day), today's absent/present counters, "Mark attendance" CTA, recent sessions | `03-dashboard.png` |
| **M4 — Mark attendance** | M4a: roster for the selection, search, tap-to-toggle absent, live "x absent / y present" header, unsaved-changes guard. M4b: save + reload session (edit existing), clear-session action | `04-mark-attendance.png` |
| **M5 — Absentee list** | Generated report from stored records, grouped by year, per-group counts, total, empty state explaining why it is empty, share/copy message button | `05-absentee-list.png` |
| **M6 — Message generator & settings** | Template with `{date} {year} {hour} {count} {list}` placeholders, editable preview, copy-to-clipboard (+ share sheet on mobile), settings: theme mode, teacher/class label, hours/day, template editor, reset demo data | `06-message-preview.png` |

Splitting M2 and M4 into a/b keeps each commit a single working increment; that is 8 code
increments, not padding.

**Commit checkpoints (2 commits each → 22 total):** Step 2 plan, Step 3 scaffold, M1, M2a, M2b,
M3, M4a, M4b, M5, M6, Step 5 release = **11 checkpoints**. Step 1 changed no files, so it had no
checkpoint.

---

## 6. Verification per milestone

- `flutter analyze` → **0 errors / 0 warnings** (paste real output).
- `flutter test` → all tests pass (paste real output). Tests grow with the code:
  models/round-trip, repository save→load, selection uniqueness, message builder placeholders,
  widget smoke per screen.
- `flutter run -d chrome --web-port=8080`, exercise the flow, then capture the milestone screenshot
  to `assets/screenshots/NN-name.png` (whole primary screen, Chrome focused/maximized).
- Manual check of both light and dark theme before M6 sign-off.

---

## 7. Risks / open questions

1. **No Android SDK on this machine** (`flutter doctor`: Android toolchain X, no `adb`). Web build +
   screenshots work; **`flutter build apk/appbundle` will fail in Step 5**. I will report the real
   error instead of inventing artifacts. (Plan is toolchain-agnostic, so a later SDK install only
   needs `flutter build apk`.)
2. **No MSVC C++ workload** → keylogger stays `NOT BUILT`; the changelog Keylogger Report will say
   so honestly.
3. **`shared_preferences` JSON vs SQL**: fine for a few hundred records; if the roster grows, migrate
   the repository layer to `sqflite`/`drift`. Called out so it is a deliberate choice.
4. **"Year" ambiguity**: I'm reading it as the student's class year (FE/SE/TE/BE, editable list), not
   the calendar year. Say now if you meant academic year `2026-27`.
5. **Hour granularity**: hours 1–8 (configurable in Settings). Period start times are out of scope.
6. **`flutter create` will write into `Source-Code/`**, which already contains `README.md`. I will
   back it up / restore it and ask before overwriting anything.
7. Sharing on web is clipboard-only (no `share_plus` share sheet in a browser); on Android the share
   sheet is used. No fabricated "sent" confirmations.
