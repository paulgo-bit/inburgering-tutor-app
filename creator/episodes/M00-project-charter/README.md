# Episode M00 — Project charter

## What Milestone 0 attempted

Materialise macOS-first project charter, rights boundaries, governance docs, Episode 0 creator package, and verification scripts — without building the application.

## What was materialised

Repository documentation under `docs/`, README, `.gitignore`, safe content READMEs, creator series files, Episode M00 package, and two verification scripts.

## What was not built

No Xcode project, Swift code, dependencies, database, exercises, microphone features, AI integrations, or `.app` package.

## Source files used

- `Vibe Code Inburgering App.txt` (macOS-first revision)
- `Competitive analysis strategy.txt` (strategic evidence)

## Actual verification commands

```bash
bash -n scripts/verify-private-content.sh
bash -n scripts/verify-project.sh
bash scripts/verify-private-content.sh
bash scripts/verify-project.sh
git diff --check
```

Results recorded in `docs/milestone-log.md`:

- `bash -n` both scripts: exit 0
- `verify-private-content.sh`: PASS=5 FAIL=0
- `verify-project.sh`: PASS=58 FAIL=0 WARN=0 (after script repair)
- `git diff --check`: exit 0

## Failures and corrections

Earlier attempts blocked on missing Git repo and non-macOS master text. Corrected by connecting the GitHub remote and installing the macOS validation package. First verify-project run failed on corpus/scan logic; script repaired and re-run green. Details in `docs/prompts-used.md`.

## Current acceptance status

Milestone 0 complete (human reviewed, 17 August 2026). Milestone 1 not started.

## Git status

Uncommitted documentation materialisation on empty `main` (no commit created by this task).

## Unresolved questions

Toolchain inspection; creator publishing; whether SwiftUI remains preferred after evidence.

## Remaining creator files

- [script.md](script.md)
- [shot-list.md](shot-list.md)
- [hyperframes-plan.md](hyperframes-plan.md)
- [rights-check.md](rights-check.md)
- [experiment.md](experiment.md)
