# Security and privacy

**Pending evidence:** No application security claims are made before implementation and testing.

## Principles

| Principle | Detail | Label |
|---|---|---|
| Local-first | Study data stays on the Mac by default | Product decision |
| Data minimisation | Collect only what personal study needs | Product decision |
| No telemetry by default | No analytics SDK assumed | Product decision |
| No secrets in Git | Keys, tokens, certificates excluded | Confirmed fact / policy |
| No personal recordings in Git | Audio/video study captures stay local | Product decision |
| No broad file-system permissions | Prefer user-selected access when introduced later | Product decision |
| App Sandbox | Future non-negotiable foundation | Product decision |
| Narrow entitlements only | Justify each entitlement | Product decision |
| Microphone | Only after explicit user action when later implemented | Product decision |

## Creator-footage privacy

Hide Apple ID, Team ID, certificates, usernames, and local paths. Do not show private notes or book pages.

## Backup and deletion

Future app should support user backup/export and deletion of local study data. Details are unresolved until architecture implementation.

## Optional AI boundary

If AI is connected later: label AI output, do not send book content, minimise personal data, and keep core study working offline.

## Milestone 0 statement

This document sets policy only. No security test results exist yet.
