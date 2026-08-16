# Prompts used

## 2026-08-17 — Milestone 0 repository materialisation and verification

| Field | Value |
|---|---|
| Date | 17 August 2026 |
| Tool | Cursor |
| Purpose | Milestone 0 repository materialisation and verification |
| Master source | `Vibe Code Inburgering App.txt` (macOS-first revision, validation marker `MACOS_CURRENT_MASTER_V2`) |
| Strategy source | `Competitive analysis strategy.txt` |
| Result status | Milestone 0 complete (human reviewed, 17 August 2026); Milestone 1 not started |

### Source files

- `Vibe Code Inburgering App.txt`
- `Competitive analysis strategy.txt`

### Task prompt summary

Full Cursor task prompt titled “Milestone 0: Repository Materialisation and Verification Only”, including hard boundaries (no Xcode/Swift/app code), source hierarchy, evidence labels, stop conditions, allowed paths, creator package requirements, verification scripts, and required final report format.

### Corrections or scope decisions during execution

1. Initial empty folder was not a Git repository — blocked until remote clone.
2. First master copy lacked macOS concepts — stopped with `MASTER_SPEC_NOT_MACOS_CURRENT`.
3. Intermediate Downloads master still Windows-first — stopped again.
4. Accepted macOS package from `Inburgering-A2-macOS-source-files-2026-08-17/` after validation.
5. Did not begin Milestone 1; did not commit.
6. First `verify-project.sh` run failed (`sort -z` corpus build + self-scan of prohibited terms); later flaky IDE `rg` searches replaced with portable `grep`.
7. Human review on 17 August 2026: explicit decision `Close M00 and commit`.

### Links

- [Milestone log](milestone-log.md)
- [Episode M00 package](../creator/episodes/M00-project-charter/README.md)
