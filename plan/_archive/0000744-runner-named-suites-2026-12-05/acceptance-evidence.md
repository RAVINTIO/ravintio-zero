---
title: "Acceptance Evidence - The runner runs named suites"
summary: "The evidence of step 11 for the pull request."
status: "active"
version: "0.1.0"
---
# Acceptance Evidence - The runner runs named suites

## Checks

| Check | Result |
|-------|--------|
| Full suite in a clean clone of commit `8736d9eb` | 600 feature suites and 19 regression suites passed, 0 failed |
| Full suite in P2, on commit `efe89549` | 600 feature suites and 19 regression suites passed, 0 failed |
| Baseline on base commit `94f09830` | 594 feature suites and 19 regression suites passed, 4 PowerShell suites failed |
| Pack mirror, prose, docs, and archetype checks | passed |
| Self-correction cycles in P3 | 0 |

Later commits change only files under `plan/`. The local run was on macOS. CI runs Ubuntu and Windows. The 4 baseline failures printed `Stack overflow` and passed in both later runs. Backlog entry 0000791 records them.

## Security

No critical, high, or medium finding. The step accepts two low findings and two informational ones. A process that leaves the process tree of its suite survives the time limit.

## Execution evidence

- A named run of one feature suite and one regression suite passed, with one pass in each total.
- A limit of 3 seconds stopped a real suite. The runner named it in both lists and exited 1.
- A name that matches no suite exited 2.
- Not verifiable: the added time of under 1 second for each suite. No run timed it on its own.

## Behaviour change

Only exit 0 passes a suite. Before this change, the runner counted a suite that exited 2 as a skip.

## Hook blocks

- `gate-write` blocked a scratch script write before the design existed. The agent dropped the script.
- `block-forced-add` blocked a stage command that held a shell variable. The agent used literal paths.

## Docs edit pass

One cycle on ADR 0388, the architecture overview, both `tests/README.md` copies, and the changelog. `prose-check.mjs` exit 0.
