# Inburgering A2 Personal Tutor

**Confirmed fact:** This is a private, personal-use, local-first, English-first macOS study companion for one user preparing for the Dutch Inburgering A2 exam.

**Product decision:** macOS is the first and current supported platform. Apple Silicon is the default development assumption pending device inspection.

**Current milestone:** Milestone 0 — project charter and rights boundaries. Status: **Complete (human reviewed, 17 August 2026)**. Milestone 1 has **not** started.

## Source precedence

1. **`Vibe Code Inburgering App.txt`** — master specification (macOS-first revision). Governs current product decisions.
2. **`Competitive analysis strategy.txt`** — strategic evidence. Terminology and conclusions are retained; public-product recommendations are deferred and do not override the private macOS scope.
3. Existing repository documentation — preserve useful work; record conflicts rather than erasing them.

## Rights and monetisation boundaries

- The study book *Inburgering A2: Studieboek NT2* is a **private reference only**, not licensed digital content. Do not copy pages, exercises, answers, images, or audio into Git or public creator assets.
- **Application monetisation** is outside current scope.
- **Creator monetisation** (original videos, templates, and build documentation) is external to the application. HyperFrames is a production tool only, not a sponsor or product being sold.

## Unofficial-project disclaimer

This project is unofficial and is **not** endorsed by Apple, DUO, the book authors, or the publisher. It must not promise exam passes or official-equivalent scoring.

## Build and test claims

No repository build, application test, `.app` package, microphone test, or Xcode verification is claimed by Milestone 0. No application code or Xcode project is created in this milestone.

## Milestone 0 verification

```bash
bash -n scripts/verify-private-content.sh
bash -n scripts/verify-project.sh
bash scripts/verify-private-content.sh
bash scripts/verify-project.sh
```

## Key links

- [Product brief](docs/product-brief.md)
- [Scope and non-goals](docs/scope-and-non-goals.md)
- [Decision log](docs/decision-log.md)
- [Milestone log](docs/milestone-log.md)
- [Episode M00 creator package](creator/episodes/M00-project-charter/README.md)
