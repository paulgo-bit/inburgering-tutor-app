# Decision log

Evidence labels: **Confirmed fact** · **Product decision** · **Assumption** · **AI suggestion** · **Strategic evidence** · **Unresolved question** · **Pending evidence**

---

## D01 — Private, local-first, English-first application

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Personal study companion, not a startup product |
| Options considered | Public multi-user app; cloud-first; multilingual-first |
| Decision | Private, local-first, English-first, single-user |
| Reason | Matches confirmed personal-use mission |
| Trade-offs | No multi-user collaboration; English required |
| Evidence | Master specification |
| Revisit trigger | Explicit scope change to public product |

## D02 — macOS as the first and current platform

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Earlier drafts assumed Windows-first testing |
| Options considered | Windows-first; cross-platform equal priority; PWA-first |
| Decision | macOS desktop is the first and current supported platform |
| Reason | Current private device and packaging path; master macOS revision |
| Trade-offs | No Windows/Linux/iOS MVP |
| Evidence | Master specification macOS-first revision |
| Revisit trigger | Explicit multi-platform decision |

### Historical note (superseded)

Earlier master text recommended Windows as the first testing platform. That instruction is **historical only** and is superseded by the macOS-first revision dated 17 August 2026. It is recorded here so stale assumptions are visible rather than silently erased.

## D03 — Apple Silicon working assumption pending inspection

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted (assumption) |
| Context | Device inspection not yet run |
| Options considered | Universal binary first; Intel-first |
| Decision | Apple Silicon default pending repository and device inspection |
| Reason | Master specification default |
| Trade-offs | May need adjustment after `arch` / Xcode inspection |
| Evidence | Master specification |
| Revisit trigger | Milestone 1 device/toolchain inspection |

## D04 — SwiftUI as provisional preference

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted (provisional) |
| Context | Native macOS private app |
| Options considered | SwiftUI; Tauri; Electron; Python desktop |
| Decision | SwiftUI with Swift is provisional preference |
| Reason | Native macOS fit for single-user private app |
| Trade-offs | Less cross-platform; learning curve; untested here |
| Evidence | Master specification |
| Revisit trigger | Toolchain evidence; blocked native path |

## D05 — Tauri as evidence-triggered fallback

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Need a primary fallback if SwiftUI path fails evidence |
| Options considered | Tauri primary; Electron primary; no fallback |
| Decision | Tauri primary evidence-triggered fallback; Electron secondary when Chromium-specific behaviour is required |
| Reason | Master specification fallback rule |
| Trade-offs | Web stack complexity if switched |
| Evidence | Master specification |
| Revisit trigger | Demonstrated need to switch stacks |

## D06 — App versus creator monetisation boundary

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Two synchronized tracks: private app and creator series |
| Options considered | Monetise the app; creator-only; both |
| Decision | Application monetisation outside scope; creator monetisation external |
| Reason | App is personal-use; commercial goal is original build documentation |
| Trade-offs | No app revenue features |
| Evidence | Master specification |
| Revisit trigger | Explicit commercial product decision |

## D07 — Study-book private-reference boundary

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Physical study book used for personal preparation |
| Options considered | Digitise book; licensed content deal; private reference only |
| Decision | Private reference only; original sample content for demos |
| Reason | Copyright and trust risk |
| Trade-offs | More original content work |
| Evidence | Master specification; strategy reference-material assumption |
| Revisit trigger | Explicit licensed rights (not expected in M00) |

## D08 — Public PWA recommendation retained but deferred

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Competitive analysis recommends responsive web/PWA for public MVP |
| Options considered | Adopt PWA now; erase recommendation; defer as evidence |
| Decision | Retain as strategic evidence; defer from current private macOS scope |
| Reason | Source hierarchy: master governs private app |
| Trade-offs | Public reach postponed |
| Evidence | Competitive analysis strategy file |
| Revisit trigger | Explicit public-product milestone |

## D09 — Mistake-to-mastery and provenance principles retained

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Strategy emphasises trust, provenance, mastery loop, paper writing |
| Options considered | Ignore strategy; adopt selectively; adopt fully including commercial wedge |
| Decision | Retain trust, provenance, mastery, paper-writing, current-information rules; defer commercial wedge |
| Reason | Aligns with private-app quality bar |
| Trade-offs | Higher content-governance overhead |
| Evidence | Competitive analysis |
| Revisit trigger | Public content distribution |

## D10 — Application monetisation outside scope

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Personal app will not initially be sold |
| Options considered | Subscriptions; one-time app purchase; free private only |
| Decision | Application monetisation outside current scope |
| Reason | Master specification |
| Trade-offs | No in-app commerce |
| Evidence | Master specification |
| Revisit trigger | Explicit change of commercial model for the app |

## D11 — Public distribution outside scope

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Local personal use |
| Options considered | App Store; public DMG; private local `.app` only |
| Decision | Public distribution outside scope; future local `.app` packaging only as later target |
| Reason | Master specification |
| Trade-offs | No TestFlight/notarisation work now |
| Evidence | Master specification |
| Revisit trigger | Explicit distribution decision |

## D12 — Milestone 0 documentation-only boundary

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Need reviewable charter before coding |
| Options considered | Start Xcode in same task; docs-only |
| Decision | Milestone 0 is documentation and governance only |
| Reason | Hard boundary before Milestone 1 |
| Trade-offs | No runnable app yet |
| Evidence | Milestone 0 task prompt; master roadmap |
| Revisit trigger | Explicit human approval to start Milestone 1 |

## D13 — Milestone 0 closed after human review

| Field | Content |
|---|---|
| Date | 17 August 2026 |
| Status | Accepted |
| Context | Materialisation verified; human review requested close and commit |
| Options considered | Hold; close only; close and commit |
| Decision | Close Milestone 0 and create the initial documentation commit |
| Reason | Explicit user decision after review board |
| Trade-offs | Creator episode still unrecorded; M01 still blocked |
| Evidence | Verification PASS=58; human instruction `Close M00 and commit` |
| Revisit trigger | None for M00; M01 requires new approval |
