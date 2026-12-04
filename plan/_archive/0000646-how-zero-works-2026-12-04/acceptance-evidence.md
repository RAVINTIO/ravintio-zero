---
title: "Acceptance evidence - 0000646-how-zero-works"
summary: "Checks, findings, and observed behaviour for step 32."
status: "active"
version: "0.1.0"
---
# Acceptance evidence - 0000646-how-zero-works

## Checks

- Full suite in a clean clone: 588 feature suites and 19 regression suites passed, 0 failed.
- Baseline on the base commit: 0 failures.
- `docs-check.mjs check`: exit 0 over 390 files.
- `sync-installed.mjs --check`: exit 0.
- Archetype gates: none installed.
- Library audit, lint, typecheck, and build: no dependency and no build target in this change.
- P3 self-correction cycles: 0. P2 had one rework of REQ-001 after a review of the doc against its sources.

## Security

- No critical or high findings.
- One informational finding about fixed inline code in the new suite.

## Execution

- The agent verified all six acceptance criteria.
- A third heading in the doc failed the check with exit 1.
- A change to the ship skill with no doc edit failed `docs-check.mjs ship` with exit 1.
- Each criterion has a run that observed it. No program was missing.

## Docs edit pass

One cycle. It changed `docs/how-zero-works.md`, ADR 0381, and `docs/manifest/README.md`. `prose-check.mjs` exited 0.

## Points for review

- The word limit of the doc is 800, raised from 700 under the chart row for step 32.
- A change to any file in a covered skill forces an edit of the doc.
- CI covers Ubuntu and Windows. The local runs covered macOS.
