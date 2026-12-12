# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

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
