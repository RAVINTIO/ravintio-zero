---
title: "Acceptance Evidence - 0000617-build-log-marker-order"
summary: "Results of the P3 checks, the security review, and execution verification."
---
# Acceptance Evidence - 0000617-build-log-marker-order

## Checks

- Archetype gates: none installed, exit 0.
- New suites: 4 of 4 pass (`test-0000617-req-001` to `req-004`).
- Suites that name `build-log-check.mjs`: 11 of 11 pass.
- `prose-check.mjs` on the changed docs: exit 0.
- Self-corrections: 0.
- Full suite: not run locally, per the chart decision row for the tool time limit. CI runs it.

## Security

No critical or high finding. The overall rating is low. The check adds no dependency and calls `git` with an argument array.

## Execution

- 10 of 10 acceptance criteria verified by running the check.
- 0 criteria are `not-verifiable`.
- The check on the archived 0000583 log prints no new finding and takes 0.16 seconds.
- The check on the archived 0000580 log prints two `Batched markers` findings, which matches its batched markers.

## Docs edit pass

- Changed docs: `docs/architecture-overview.md`, `docs/adr/0355-check-marker-order-in-the-build-log.md`.
- Cycles: 1. One sentence changed to state the one-minute tolerance.
- Final `prose-check.mjs` exit code: 0.
