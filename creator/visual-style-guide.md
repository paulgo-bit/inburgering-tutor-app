# Visual style guide

## Direction

Calm macOS-oriented visual language: clear hierarchy, restrained motion, readable type, original diagrams.

## Allowed

- Original diagrams and overlays
- File-tree and decision cards from real repo state
- Status chips: passed / failed / pending / not run

## Prohibited

- Readable book pages
- Imitation of the book cover or page design
- Apple account or signing information
- Local usernames or private paths
- Turning missing evidence into green checks

## HyperFrames safe areas

| Aspect | Safe area guidance |
|---|---|
| 16:9 | Keep critical text inside central ~80% width and above lower-third band |
| 9:16 | Keep titles in upper third; avoid extreme edges for kinetic type |

## Type and overlays

- Readable type sizes for mobile and desktop viewers
- Limited overlay density — do not caption every sentence
- Prefer one primary on-screen message at a time

## Test-result cards

| State | Visual rule |
|---|---|
| Passed | Only when command output shows success |
| Failed | Show when command fails |
| Pending | Yellow/neutral — awaiting run or human review |
| Not run | Explicitly labelled; never green |

## Status honesty

Cards such as `CODE: NOT STARTED` and `APP TESTS: NOT RUN` are preferred over implied progress.
