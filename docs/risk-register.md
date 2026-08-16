# Risk register (Milestone 0)

Mitigations listed here are **documented controls**, not completed work unless verification evidence says otherwise.

| Risk ID | Category | Description | Likelihood | Impact | Mitigation | Early-warning signal | Owner | Status | Review trigger |
|---|---|---|---|---|---|---|---|---|---|
| R01 | Scope | Stale Windows-first instruction remains active | Medium | High | macOS-first master; verify-project scan; decision log historical note | Windows packaging terms in active docs | Project owner | Open | Any doc edit |
| R02 | Evidence | Competitive analysis replaced by generic advice | Medium | High | Cite strategy file; retain labels | Loss of trust/provenance language | Project owner | Open | Strategy refresh |
| R03 | Scope | Public PWA/commercial recommendation adopted as current scope | Medium | High | Explicit deferral in scope docs | PWA treated as MVP | Project owner | Open | Scope change request |
| R04 | Copyright | Copyrighted or near-derivative book material enters Git | Medium | Critical | Rights policy; private_content ignore; originality tests | Book text in diff | Project owner | Open | Content addition |
| R05 | Privacy | Private notes or recordings become trackable | Medium | High | gitignore; verify-private-content.sh | Tracked files under private_content | Project owner | Open | Before each commit |
| R06 | Monetisation | Application monetisation leaks into private app scope | Low | Medium | Scope table; decision log | Payments features proposed | Project owner | Open | Feature proposals |
| R07 | Creator | HyperFrames presented as sponsor/endorser/revenue partner | Low | Medium | Creator disclosures | Sponsor wording | Project owner | Open | Episode publish |
| R08 | Evidence | Creator script invents build/test/audience/cost/revenue results | Medium | High | Truthfulness rules; pending labels | Green checks without output | Project owner | Open | Script review |
| R09 | Integrity | Source files modified during M00 | Low | Critical | Hash before/after; do not edit sources | Hash mismatch | Project owner | Open | End of task |
| R10 | Integrity | Existing uncommitted work overwritten | Low | High | Inspect before edit; no stash/reset | Unexpected diffs | Project owner | Open | Before edits |
| R11 | Scope | Application code or Xcode project created in M00 | Low | High | Allowed-path list | New .swift/.xcodeproj | Project owner | Open | Continuous |
| R12 | Governance | Empty placeholders look like completed work | Medium | Medium | Non-empty required files; verification scripts | Hollow checklists | Project owner | Mitigated | Content edits |
| R13 | Process | Milestone 0 incorrectly marked complete | Medium | High | Explicit human close decision recorded | Premature completion language | Project owner | Closed | 17 Aug 2026 human review |
| R14 | Process | Milestone 1 begins before approval | Medium | High | Hard boundary in README and logs | Xcode/Swift work starts | Project owner | Open | Explicit M01 approval |
| R15 | AI | Unreviewed AI questions treated as ready content | Medium | High | Provenance + review states | Bulk AI dumps | Project owner | Open | Content model |
| R16 | macOS | Apple Silicon assumption wrong for device | Low | Medium | Pending inspection in M1 | arch mismatch | Project owner | Open | Device inspect |
| R17 | Accessibility | Mouse-only flows ship later | Medium | Medium | Accessibility doc requirements | Keyboard gaps | Project owner | Open | UI milestones |
| R18 | Provenance | Official facts hard-coded without dates | Medium | High | Official source register template | Undated exam claims | Project owner | Open | Content claims |
