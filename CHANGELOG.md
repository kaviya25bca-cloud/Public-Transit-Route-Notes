# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [4b86c2e] - 2026-12-31 11:11:14 IST

- **Progression**: `20fc160` --> `e55055e` --> `4b86c2e`
- **Old Commit Hash**: `20fc160` (changelog commit: `e55055e`)
- **New Commit Hash**: `4b86c2e`
- **Timestamp (IST)**: `2026-12-31 11:11:14 IST`
- **Commit Message**: `feat(data): add offline route repository`

### Progression Summary
Added TransitRoute and TransitStop models with JSON serialization.
Implemented shared-preferences seed storage and the offline route repository.
Updated the dashboard data card and added route repository tests and screenshot.

---

## [20fc160] - 2026-12-31 11:07:28 IST

- **Progression**: `0ecdb2b` --> `f269493` --> `20fc160`
- **Old Commit Hash**: `0ecdb2b` (changelog commit: `f269493`)
- **New Commit Hash**: `20fc160`
- **Timestamp (IST)**: `2026-12-31 11:07:28 IST`
- **Commit Message**: `docs: add M1 app shell screenshot`

### Progression Summary
Captured the real M1 app shell screenshot in assets/screenshots/01-app-shell.png.
Confirmed the Public Transit Route Notes Home, Favorites, and Settings navigation shell.
Recorded the screenshot checkpoint in the progression history.

---

## [0ecdb2b] - 2026-12-31 11:04:00 IST

- **Progression**: `a366847` --> `0cb5ed1` --> `0ecdb2b`
- **Old Commit Hash**: `a366847` (changelog commit: `0cb5ed1`)
- **New Commit Hash**: `0ecdb2b`
- **Timestamp (IST)**: `2026-12-31 11:04:00 IST`
- **Commit Message**: `feat(ui): add app shell and route notes structure`

### Progression Summary
Replaced the rainwater template with the Public Transit Route Notes shell.
Added Home, Favorites, and Settings navigation with light, dark, and system themes.
Updated package, Android, web metadata, dependencies, and the shell widget test.

---

## [a366847] - 2026-12-31 10:58:28 IST

- **Progression**: `a95a8d8` --> `a366847`
- **Old Commit Hash**: `a95a8d8`
- **New Commit Hash**: `a366847`
- **Timestamp (IST)**: `2026-12-31 10:58:28 IST`
- **Commit Message**: `docs: add implementation plan`

### Progression Summary
Added the implementation plan for Public Transit Route Notes.`nDefined six build milestones, screenshots, offline persistence, and verification expectations.`nDocumented screens, bottom navigation, themes, and the lib folder structure.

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
