# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [83d143e] - 2026-12-12 15:20:24 IST

- **Progression**: `f4d9c74` --> `626f560` --> `83d143e`
- **Old Commit Hash**: `f4d9c74` (changelog commit: `626f560`)
- **New Commit Hash**: `83d143e`
- **Timestamp (IST)**: `2026-12-12 15:20:24 IST`
- **Commit Message**: `chore(release): add absentees list 1.0.0 apk`

### Progression Summary
- Added the release APK `apk/absentees-list-1.0.0.apk` (49.18 MB) built for `com.example.absentees_list` 1.0.0 with minSdk 24 and target 36.
- Build required installing a user-local toolchain: Temurin JDK 17, Android cmdline-tools, platform-tools, platform 36, build-tools 36.0.0, NDK 28.2 and CMake 3.22.1.
- The APK is debug-signed and not tested on a device (none attached); the web preview at localhost:8080 stayed live throughout.

### Keylogger Report
- New log `2026-12-12__15-00-38.log` (1.3 KB) starts at 15:00 and records prompts about packages, dependencies, creating the APK and `git add .`.
- Those keystrokes match this release checkpoint and confirm the APK was staged deliberately rather than by accident.
- No keystrokes were captured for the Gradle/NDK installs themselves; only the typed requests and staging commands appear.

---

## [f4d9c74] - 2026-12-12 14:40:03 IST

- **Progression**: `0fd2e08` --> `53f609e` --> `f4d9c74`
- **Old Commit Hash**: `0fd2e08` (changelog commit: `53f609e`)
- **New Commit Hash**: `f4d9c74`
- **Timestamp (IST)**: `2026-12-12 14:40:03 IST`
- **Commit Message**: `feat(branding): add app logo to header, launcher and web icons`

### Progression Summary
- Added the supplied logo as `Source-Code/assets/images/logo.png` plus a reusable `AppLogo` widget shown in the app bar on every tab.
- Regenerated Android launcher icons (mdpi-xxxhdpi), web icons (192/512/maskable) and favicon from the logo; set manifest theme colour to indigo.
- Verified analyze (0 errors/warnings) and 10 passing tests; rebuilt web release and captured `assets/screenshots/05-branding.png`. Commit also includes the staged `assets/images.jpg` and two earlier screenshots.

### Keylogger Report
- Latest log `2026-12-12__14-00-04.log` grew to 4,825 B with activity through 14:38, so keylogging is now active.
- It records the localhost:8080 search, the `?tab=` URL visits, the logo prompt, and the `git add .` / `yes` that staged these files.
- This is the first commit with matching keylog evidence; earlier reports said NOT RUNNING.

---

## [0fd2e08] - 2026-12-12 14:30:24 IST

- **Progression**: `0345c29` --> `9cc7907` --> `0fd2e08`
- **Old Commit Hash**: `0345c29` (changelog commit: `9cc7907`)
- **New Commit Hash**: `0fd2e08`
- **Timestamp (IST)**: `2026-12-12 14:30:24 IST`
- **Commit Message**: `feat(app): build absentees list attendance message generator`

### Progression Summary
- Built the Flutter Absentees List app: dashboard for date/year/type/hour selection, searchable 28-student roster, attendance marking, grouped absentee list, message preview and settings.
- Added offline persistence (shared_preferences) with your 28 students seeded across FE/SE/TE/BE and demo absences, Material 3 light/dark themes, and tab deep links.
- Verified with flutter analyze (0 errors/warnings) and 10 passing tests; screenshots 01-dashboard, 02-students, 03-absentees, 04-settings captured at localhost:8080. APK build blocked: no Android SDK.

### Keylogger Report
- Newest log `2026-12-12__14-00-04.log` still ends near 14:12 with the earlier Notepad/Chrome setup session; no keys were recorded while the app was written.
- check.ps1 reports the keylogger NOT BUILT and NOT RUNNING, so compile, test and screenshot steps are absent from the log.
- Commit actions therefore have no matching keystrokes; reported truthfully instead of inferring activity.

---

## [0345c29] - 2026-12-12 14:13:31 IST

- **Progression**: `6103669` --> `061f150` --> `0345c29`
- **Old Commit Hash**: `6103669` (changelog commit: `061f150`)
- **New Commit Hash**: `0345c29`
- **Timestamp (IST)**: `2026-12-12 14:13:31 IST`
- **Commit Message**: `docs(plan): add implementation plan for absentees list app`

### Progression Summary
- Added `IMPLEMENTATION_PLAN.md` (167 lines) covering goal, screens, offline data model, Material 3 theme and the `lib/` structure for the Absentees List app.
- Split delivery into milestones M1-M6 (eight working increments), each with its screenshot, verification step and a 22-commit / 11-checkpoint budget.
- Recorded the real risks: no Android SDK (APK/AAB will not build), MSVC keylogger not built, and the shared_preferences vs SQL trade-off.

### Keylogger Report
- Read newest log `2026-12-12__14-00-04.log` (96 B): Notepad, Chrome and VS Code activity from 14:00 to 14:12, no keystrokes for writing the plan itself.
- It records the environment checks (`opencode --version`, `node`/`npm --version`) and pasting the app brief into the opencode session.
- The trailing `git add .`, `/comm...` and `yes` keys line up with this checkpoint; check.ps1 still reports the keylogger NOT RUNNING.

---

## [6103669] - 2026-12-12 13:50:32 IST

- **Progression**: `4d3b5f8` --> `6103669`
- **Old Commit Hash**: `4d3b5f8`
- **New Commit Hash**: `6103669`
- **Timestamp (IST)**: `2026-12-12 13:50:32 IST`
- **Commit Message**: `first commit`

### Progression Summary
Checked out the main branch from origin/main (4d3b5f8) and moved the test-application template files into the repository root.
Committed 19 project files (Source-Code/, apk/, assets/, setup/, PROMPT.md, README.md, opencode.json, .gitignore) under commit 6103669 (first commit).
Removed the nested .git folder from test-application so all project files are tracked directly on main.

### Keylogger Report
Inspected setup/keylogger/Windows/logs/2026-12-12__13-33-37.log (copied from the active keylogger output in test-application/setup/keylogger/Windows/logs/).
The log records setting up origin for 24bct044, running git remote -v and git add ., and invoking /commit-progression-changelog-builder with the message first commit.
Later entries in the same log show the user asking why main was empty online, running git branch, and directing to push only on main.
These recorded actions match moving the template files to the root and creating commit 6103669 on main.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
