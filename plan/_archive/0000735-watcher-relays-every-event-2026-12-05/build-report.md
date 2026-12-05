---
title: "Build report - 0000735-watcher-relays-every-event"
summary: "Assessment of the run for initiative 0000733 step 2."
---
# Build report - 0000735-watcher-relays-every-event

**Run speed:** standard

## Phases

| Phase | Wall clock (minutes) | Agents | Tier |
|-------|----------------------|--------|------|
| P0 Discovery | 2 | 0 | primary |
| P1 Plan | 0 | 0 | primary |
| P2 Implement | 59 | 7 | primary |
| P3 Validate and Accept | 11 | 2 | primary |
| P4 Ship | 0 at the block close. CI and the archive followed it. | 0 | primary |

## Parallelism

- P3 dispatched the security review and the docs edit pass together.
- P2 ran its units in sequence, because they share the watcher and its suite.
- P1 wrote two requirements inline.

## Self-corrections

- One rework, on REQ-001. It was avoidable if the plan had named when the serial record resets.

## Improvements by phase

- P2: waiting on the baseline suite took most of the phase while four steps loaded the machine.
- P3: write replay scripts to a path that the design permits from the start.

## Inherited failures

Inherited failures: none

## Postmortems

- `plan/postmortems/2026-12-05-watcher-serial-record-outlives-step.md`

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 484 (run 47467934843) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | primary | 2 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |

Retrospective: plan/retrospectives/0000735-watcher-relays-every-event-2026-12-05.md
