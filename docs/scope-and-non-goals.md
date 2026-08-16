# Scope and non-goals

## Current MVP boundary

**Product decision:** Private native macOS desktop application for one user’s personal Inburgering A2 study. English interface; Dutch practice; local-first storage; original sample content; mistake-to-mastery basics; no public distribution.

## Milestone 0 scope

Documentation and governance only:

- Project identity and source precedence
- Product brief, target user, scope
- macOS platform and provisional technology decisions
- Rights, provenance, security, privacy, accessibility policies
- Risk register, test plan, decision and milestone logs
- Episode 0 creator package and HyperFrames monetisation experiment record
- Safe `private_content/` and `sample_content/` boundaries
- Git verification scripts

## Milestone 0 non-scope

- Xcode project, Swift sources, packages, targets, schemes
- Entitlements, signing, builds, `.app` / installer packaging
- Database, exercises, audio/microphone, AI integrations
- Dependency manifests and build pipelines
- Milestone 1 creator package (`M01-*`)
- Commits, pushes, or claiming Milestone 0 complete

## macOS-only decision

macOS is the first and current supported platform. Windows, Linux, iOS, and iPadOS are outside the MVP.

## Application monetisation exclusion

**Product decision:** Application monetisation remains outside scope. No payments, subscriptions, or in-app commerce in the private app.

## Creator monetisation boundary

Original creator content about the build may be monetised outside the application. HyperFrames is a production tool only.

## Deferred public-product recommendations

**Strategic evidence — deferred, not current scope:**

- Responsive PWA / public web delivery
- Repeat-taker commercial wedge
- One-time access and component packs
- Subscription experiments for a public product

## Explicit application non-goals

- Pass guarantees; exact pass probabilities; official-equivalent scoring
- Digital reproduction of the study book
- Cloud sync, public accounts, social features, tutor marketplace
- B1/B2 content in MVP
- App Store / TestFlight / notarised public distribution

## Change-control rule

Any expansion beyond this boundary requires an explicit dated decision-log entry before implementation.

## Boundary table

| Area | In private app? | In creator videos? | In Git? | Notes |
|---|---|---|---|---|
| Private app product | Yes (future) | Shown only with safe demos | Code later; not in M00 | Personal use |
| Creator videos | No | Yes | Scripts/plans yes; footage no by default | Original process |
| Original downloads and templates | No | May link | Templates may be original | Creator offer |
| Study-book content | Private reference metadata only | Never readable pages | Never book material | Private reference boundary |
| HyperFrames | No | Production tool | Plans yes | Not a sponsor or sold product |
| Sponsorship / affiliate disclosures | N/A in app | Required when used | Disclosure text in creator docs | Honest labelling |
| Revenue reporting | Outside app scope | Logged as pending/evidence | Monetisation log only | No invented figures |
