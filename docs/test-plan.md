# Test plan — Milestone 0 verification only

Application, Xcode, unit, UI, microphone, and `.app` tests are **out of scope**.

## Checks

1. **Documentation checks** — required Milestone 0 files exist and are non-empty  
2. **Source-integrity checks** — canonical sources present; SHA-256 unchanged across the task  
3. **Private-content Git-ignore test** — `scripts/verify-private-content.sh`  
4. **Required-file checks** — `scripts/verify-project.sh`  
5. **Stale-platform-instruction scan** — prohibited Windows implementation remnants in active generated docs  
6. **Scope-diff review** — every changed path classified against allowed paths  
7. **Markdown and shell-script review** — `bash -n` on both scripts; manual markdown sense-check  
8. **Manual rights and privacy review** — no book material, private notes, or invented metrics  

## Evidence-capture rules

- Capture complete command output  
- Never write “tests passed” without actual output  
- Distinguish `PASS`, `FAIL`, `WARN`, `Pending`

## Failure-reporting format

```text
CHECK: <name>
RESULT: FAIL
EVIDENCE: <exact output or file path>
CORRECTION: <what was changed, if any>
```

## Execution

```bash
bash -n scripts/verify-private-content.sh
bash -n scripts/verify-project.sh
bash scripts/verify-private-content.sh
bash scripts/verify-project.sh
git diff --check
```

Verification results belong in `docs/milestone-log.md` after commands actually run.
