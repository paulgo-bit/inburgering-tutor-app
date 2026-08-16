# Content rights and provenance

**Important:** This policy is conservative project governance, not legal advice.

## Study-book private-reference rule

**Confirmed fact / Product decision:** *Inburgering A2: Studieboek NT2* by Ad Appel and Kirsten Verpaalen is a private study reference, not licensed digital content for the app or repository.

## Prohibited

- Bulk scan, OCR, digitise, translate, or reproduce the book
- Copy exercises, passages, dialogues, answer keys, images, audio, or page layouts into the app, Git, or public videos
- Generate near-duplicates of identifiable book exercises
- Market the app or videos as an official digital book
- Suggest endorsement by Apple, DUO, authors, or publisher

## Private reference metadata allowed

Chapter numbers, page references, completion status, bookmarks, and the user’s own paraphrased notes — kept private and never auto-included in creator assets.

## Original sample-content requirement

All demonstrable exercises must come from original examples, personal notes, official public objectives, or explicitly licensed sources.

## Content classes

| Class | Description |
|---|---|
| Private reference metadata | Book navigation aids; not book text |
| Original sample | Repository-safe demonstration content |
| AI-generated draft | Must be labelled and reviewed |
| Official-linked fact | Sourced, dated; not product decision |
| Uncertain | Flag for review; do not use quietly |

## Mandatory provenance fields

Unique ID, exam component or skill, topic, learning objective, difficulty, source type, author, AI-generated status, review status, created date, last-reviewed date, version, `public_demo_safe`.

## Review states

`draft` → `needs_review` → `reviewed` → `approved_for_private_use` → (optional later) `approved_for_public_demo`

## `public_demo_safe` default

**Product decision:** `public_demo_safe` defaults to `false`.

## Near-derivative test

If a learner familiar with the book would recognise the item as essentially the same exercise, treat it as prohibited near-derivative.

## Originality test

Could this item exist without the book’s specific wording, sequence, or media? If not, do not use it.

## Content-incident procedure

1. Stop distribution of the item  
2. Remove from Git and demos if present  
3. Record incident in milestone/risk notes  
4. Replace with original reviewed content or withdraw  
5. Do not silently reintroduce

## AI-generated-content disclosure

Clearly label AI-generated practice and feedback. Prefer fewer reviewed items over many unreviewed ones (**strategic evidence**).

## Public-video review gate

No readable book pages, complete questions, or answer keys in public videos. A qualified NT2 reviewer becomes required before publicly distributing educational content or scaling outcome claims (**strategic evidence**).

## Study-book private-reference boundary

Restated for verification: the study book remains a private reference only; repository learning content must be original.
