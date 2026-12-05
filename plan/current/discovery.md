---
title: "Discovery - 0000747-ship-order-and-suite-reuse"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000747-ship-order-and-suite-reuse

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.
> Unreadable signal: say so, and coaching proceeds.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` has feature folders and `docs/about.md` exists |
| Git pre-flight | Initiative step: the driver cut `feat/0000747-ship-order-and-suite-reuse` from the initiative branch at `09b69a00` |
| Skills inbox | empty |
| Track | `full` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.194.0`
- Prior features: steps 1, 2, 3, 5, and 8 of initiative 0000733 merged on 2026-12-05
- Constraining ADRs: ADR 0380 (ship checks doc updates and append-only ADRs)
- Component map: one component, `ravintio-zero`, a component pack with source in `src/ravintio-zero/` and an installed mirror in `ravintio-zero/`

## Code findings

- Ship Step 3 runs `docs-check.mjs ship`. Ship Step 4 item 3 accepts the ADRs and adds the index rows later.
- `ravintio-implement` runs one full suite before P2 completes, in the working tree.
- `ravintio-validate-and-accept` runs the full suite in a clean clone of `HEAD` with `clean-clone-test.mjs`.
- `clean-clone-test.mjs` prints no commit id, so no later phase can match a saved output to a commit.
- `ravintio-validate-and-accept` sets no rule for what a live-run stop must show.
