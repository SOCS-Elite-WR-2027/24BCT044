# 📱 Common Prompt — Build a Flutter Mobile App

> **Before pasting:** open your AI chat, **add the agent/model** you want to use, **select it**,
> then paste the block below. Fill in the five `<...>` lines and send.

---

```text
Build a mobile application with Flutter.

App name: <YOUR APP NAME>
Statement: <1-2 lines: what the app does, and who it is for>
Outcome: <1-2 lines: what "done" looks like when you open the app>
Template: <TEMPLATE REPO URL, or the folder path on this machine>
Working folder: Source-Code (the Flutter project lives and runs from here)

STANDING RULES - apply to every step below:
- COMMIT CHECKPOINT: after finishing a step, print ONE block and stop:
      Milestone : <what just finished>
      Changed files:
        M  Source-Code/lib/...
        ?? assets/screenshots/NN-name.png
      Ready to commit?  Suggested message: feat(ui): add dashboard screen
      Commands on "yes": git add <files> -> git commit -m "<msg>" ->
        git commit -m "docs(changelog): record progression for <hash>" -> git push
  Then wait for my reply. "yes" accepts the suggestion; any other text replaces it; "no" skips
  this checkpoint. Never stage, commit or push without my reply. Do not print the file list
  twice. If the working tree is clean, print "nothing to commit" and continue.
- Every commit goes through the commit agent (skill commit-progression-changelog-builder):
  primary commit with my message, then a separate docs(changelog): record progression for <hash>
  commit, then push. That is 2 commits per checkpoint; do not skip the changelog commit.
  After the push, report only the two short hashes and the push result - not the full log.
- SCREENSHOT - I take it, you never do. When a milestone is code-complete, print exactly:

      SCREENSHOT NEEDED -> assets/screenshots/NN-name.png
      Window: the standalone app window, maximised, nothing else visible
      Take it now, then reply "done".

  Then STOP and wait.

  Rules:
  - Do NOT run any screenshot script, do NOT loop over windows, do NOT take the capture
    yourself, and do NOT read the image back.
  - After my "done", verify only this: the file exists, was modified in the last 5 minutes,
    and is larger than 10 KB. Report those three facts. That is the whole verification.
  - If I say I could not capture it, write "screenshot not captured" in the changelog entry.
    Never reuse an older image and never fabricate one.
  - Reference the file in that checkpoint's changelog entry.
- TOKEN DISCIPLINE: batch a milestone's file writes in one pass, run `flutter analyze` and
  `flutter test` once per milestone, and paste only the last 5 lines of any long command output.
  Restart the dev server at most once per milestone, with its log reduced to 3 lines.
- Ask before overwriting any existing file. Show real command output. If a tool is missing,
  say so plainly and continue with what is possible.
- Never commit secrets or android/local.properties. Never force-push.
  Never invent test results, screenshots or keylogger logs.
- Ask before overwriting any existing file. Show real command output. If a tool is missing,
  say so plainly and continue with what is possible.
- Never commit secrets or android/local.properties. Never force-push.
  Never invent test results, screenshots or keylogger logs.

STEP 1 - Audit the template and take a baseline commit
  1. Print the repo tree for Source-Code/, apk/, assets/ and setup/ (files only, no build junk:
     .dart_tool/, build/, .idea/, *.iml, android/local.properties).
  2. Check tools: flutter --version, git --version, python --version, adb devices,
     and whether OpenCode is configured. Report a PASS / MISSING table.
  3. Check the agent wiring exists:
       setup/.agents/skills/commit-progression-changelog-builder/SKILL.md
       setup/AGENTS.md   setup/COMMIT_COMMAND.md   opencode.json
       setup/keylogger/Windows/logs/.gitkeep
  4. Check git: branch, remote origin, staged files, uncommitted changes.
  5. If anything is missing or uncommitted, report it, then print one commit block.
  Do not change any file in this step. Audit and report only.

STEP 2 - Implementation plan (show it before writing any code)
  1. Write IMPLEMENTATION_PLAN.md at the repo root containing:
     - Goal restated from Statement and Outcome
     - Screens (one line each) and the bottom navigation items
     - Data model and local persistence approach (offline-first)
     - Theme (Material 3, light + dark) and folder-by-folder file structure for lib/
     - Milestones M1 ... M6, each small enough to be one working, commit-ready increment
     - Which milestone produces which screenshot
     - Verification at each milestone (flutter analyze, flutter test)
     - Risks / open questions
  2. Print the plan in chat as a short table (milestone -> what it delivers).
  3. Wait for my approval. Do not write app code yet.
  4. Print one commit block for IMPLEMENTATION_PLAN.md and wait.

STEP 3 - File structure and first push
  1. In Source-Code/: if empty, run
       flutter create . --project-name <your_app> --org com.example --platforms=android,web
  2. Create the folder/file skeleton from the plan (empty or stub files, compiling).
  3. Print the resulting lib/ tree and confirm it matches IMPLEMENTATION_PLAN.md.
  4. Git: confirm the `origin` remote. If there is none, STOP and ask me for the URL -
     never invent one. Then first push of master.
  5. Ask before pushing, and print one commit block.

STEP 4 - Build the app, milestone by milestone, with commits and screenshots
  Each milestone is split into two committed increments (for example M3a logic, M3b UI) so
  every commit is a real, runnable change. For each increment:
    a. Implement it (Material 3, light + dark theme, bottom navigation, offline-first,
       no login unless the Statement needs one).
    b. Run flutter analyze -> 0 errors, and flutter test -> passes. Paste only the last 5 lines.
    c. Print the "SCREENSHOT NEEDED -> assets/screenshots/NN-short-name.png" line, name the
       window, then STOP and wait for my "done". Verify only existence, age and size.
    d. Print one commit block (see STANDING RULES) and wait for my reply.
  Target: 30-40 commits by the end of Step 5, and 5-6 development screenshots.
  Suggested checkpoints (2 commits each, 32 total):
    1 plan | 2 scaffold | 3 M1 seed data | 4 M2 search + sort
    5 M3a filter logic | 6 M3b filter UI
    7 M4a fee + facility detail | 8 M4b contact actions
    9 M5a compare table | 10 M5b cheapest highlight
    11 M6a notes CRUD | 12 M6b persistence | 13 M6c settings
    14 accessibility + dark-theme pass | 15 Source-Code/README.md | 16 release
  Rules for the count: never pad with empty or no-op commits to reach a number. If the app
  genuinely needs fewer, say so plainly. If an increment is still too big, split it again.

STEP 5 - Release artifacts and final report
  1. flutter analyze and flutter test one last time (real output).
  2. flutter build apk --release
     -> copy build/app/outputs/flutter-apk/app-release.apk to apk/<app_name>-1.0.0.apk
  3. flutter build appbundle --release
     -> copy build/app/outputs/bundle/release/app-release.aab to apk/<app_name>-1.0.0.aab
  4. Report the size of both files. Do NOT commit the .apk/.aab unless I say so - they are
     large build artifacts. Keep apk/README.md only.
  5. Keylogger check (Windows only - skip and say "unsupported on this OS" elsewhere):
     run setup\keylogger\Windows\check.ps1
       NOT BUILT   -> report that klog_main.cpp is source only and build.ps1 needs the
                      "Desktop development with C++" workload; do not fake it
       NOT RUNNING -> start it with run.ps1, then check again
       RUNNING + LOGGING -> confirm the newest file in setup/keylogger/Windows/logs/ is growing
  6. Print one commit block for the final state, then push.

FINAL REPORT - list for me:
  app name + package id, files created, commit count and hashes, screenshots saved,
  analyze/test results, APK path + size, AAB path + size, keylogger status, changelog entries.
```

---

## Folder roles

| Folder | Purpose |
|---|---|
| `Source-Code/` | The Flutter application. All `flutter` commands run from here. |
| `setup/` | Project scaffolding: the commit agent (`.agents/`), `AGENTS.md`, `COMMIT_COMMAND.md`, the keylogger. |
| `apk/` | Release `.apk` / `.aab` copied here at the end. Generated, never hand-edited. |
| `assets/` | Screenshots in `assets/screenshots/` — the 5–6 development images live here. |

## After the agent finishes

```powershell
cd Source-Code
flutter run -d chrome --web-port=8080     # quick preview
flutter run -d web-server --web-port=8080 # stable server for screenshots
flutter run                                # on a connected Android device
```

The keylogger: `cd setup\keylogger\Windows` → `.\build.ps1` → `.\run.ps1` → `.\check.ps1`.
It writes `logs\YYYY-MM-DD__HH-MM-SS.log`, which the commit agent reads into the
**Keylogger Report** section of `CHANGELOG.md`.

## Where the 30+ commits come from

The workflow makes **2 commits per checkpoint** (change + `docs(changelog)`), and each milestone
is split into two real increments instead of one, so the plan has 16 checkpoints:

| Checkpoint | Commits |
|---|---|
| Step 1 — audit | 2 |
| Step 2 — implementation plan | 2 |
| Step 3 — structure + first push | 2 |
| M1 seed data · M2 search + sort | 4 |
| M3a filter logic · M3b filter UI | 4 |
| M4a fee detail · M4b contact actions | 4 |
| M5a compare · M5b cheapest highlight | 4 |
| M6a notes · M6b persistence · M6c settings | 6 |
| Accessibility + dark-theme pass | 2 |
| `Source-Code/README.md` | 2 |
| Step 5 — release | 2 |
| **Total** | **32** |

Add the two spare slots only if an increment genuinely overflows, which lands in the 30–40 band
without a single no-op commit. The six development screenshots still live in
`assets/screenshots/`.

## Notes

- `Template:` is a placeholder on purpose — replace it with the repo URL or the local folder path
  on whichever machine you paste this.
- **You** take every screenshot; the agent names the file and window, then waits. It verifies the
  PNG only by existence, age and size — it does not open it.
- The `.apk` and `.aab` are built and reported but not committed unless you ask; a 50 MB+ binary
  in Git triggers GitHub's size warning.
- The keylogger is Windows-only (`.ps1` + MSVC). On another OS the agent reports it as
  unsupported instead of failing.