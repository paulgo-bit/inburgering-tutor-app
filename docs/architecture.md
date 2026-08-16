# Architecture (planning only)

**Confirmed fact:** No application architecture has been implemented yet. No Xcode project, Swift package, Tauri app, or Electron app exists in this repository as of Milestone 0 materialisation.

## Provisional preference

**Product decision:** Native **SwiftUI with Swift** is the current provisional preference for this private macOS-only application. It is not tested and not irreversible.

## Alternatives

| Option | Role | Label |
|---|---|---|
| SwiftUI + Swift | Provisional preference | Product decision |
| Tauri + modern web frontend | Primary evidence-triggered fallback | Product decision |
| Electron + modern web frontend | Secondary alternative when Chromium-specific behaviour is demonstrably necessary | Product decision |

## Decision criteria

macOS-native fit, Apple Silicon support, vibe-coding friendliness, Cursor support, setup complexity, local storage, packaging difficulty, security (including future App Sandbox), maintainability, solo-builder suitability, and demonstration ease. Cross-platform reach weighs less than macOS fit for the current private MVP.

## Why macOS fit outweighs cross-platform reach now

**Product decision:** The app is for one user on macOS. Native fit, local packaging toward a `.app` bundle, and clearer sandbox/entitlement story matter more than multi-OS reach at this stage.

**Strategic evidence retained but deferred:** Competitive analysis recommends responsive PWA delivery for a possible future public product. That recommendation does not override the current private macOS implementation.

## Evidence that could reverse the decision

- Toolchain or repository evidence that SwiftUI/Xcode setup is blocked or unsuitable
- Demonstrated need for web-stack productivity that outweighs native fit
- Demonstrated need for Chromium-specific behaviour (Electron secondary path)

## High-level planning diagram

```mermaid
flowchart TB
  subgraph futureApp [Future macOS app - not implemented]
    UI[SwiftUI UI provisional]
    Logic[Study and progress logic]
    Content[Original content store]
    PrivateMeta[Private reference metadata]
    OptionalAI[Optional AI service]
  end
  UI --> Logic
  Logic --> Content
  Logic --> PrivateMeta
  Logic -.-> OptionalAI
  subgraph repo [Repository now]
    Docs[docs governance]
    Sample[sample_content original only]
    PrivateDir[private_content git-ignored]
    Creator[creator packages]
  end
```

## Local-first boundaries

Core study and progress must work without a live AI connection. Data stays local by default. No cloud sync in MVP scope.

## Optional AI boundary

AI may explain errors, generate original practice, or support role-play later — always labelled, never copying the book, never claiming official scoring authority.

## Content separation

- `private_content/` — private notes/reference metadata; Git-ignored except README
- `sample_content/` — original demonstration content only
- `creator/` — original process documentation; not application runtime content

## Future App Sandbox and entitlements

**Product decision (future):** App Sandbox as a non-negotiable foundation; narrow entitlements only; microphone only after explicit user action when later implemented; user-selected file access when introduced.

## Packaging

**Product decision:** Initial future package target is a local `.app` bundle. App Store, TestFlight, Developer ID distribution, notarisation, and public downloads are outside scope.

## Unresolved environment questions

- Mac architecture confirmation
- macOS, Xcode, and Swift versions
- Whether any pre-existing native project appears later

**Pending evidence:** All environment and build questions belong to Milestone 1 inspection, not this documentation milestone.
