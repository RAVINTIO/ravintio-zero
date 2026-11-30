# Build report - 0000641-local-web-console

Run speed: standard.

## Phases

| Phase | Wall clock (minutes) | Agents | Tier | Parallel batches |
|-------|----------------------|--------|------|------------------|
| P0 Discovery | 2 | 0 | primary | 0 |
| P1 Plan | 3 | 0 | primary | 0 |
| P2 Implement | 54 | 0 | primary | 0 |
| P3 Validate and Accept | 2 | 0 | primary | 0 |
| P4 Ship | 11 | 0 | primary | 0 |

## Parallelism

- The plan listed batch 1 with two independent units (U1 and U2). The agent ran them in sequence inline. The units share one test convention, and a hand-off would cost more than it saves.
- No phase used a subagent.

## Self-corrections

- 1 self-correction. P3 found that a failing snapshot after the event stream headers could stop the server. The P2 suite had no check for that path, so the defect was avoidable. Postmortem: `plan/postmortems/2026-11-30-console-event-stream-headers.md`.

## Improvement suggestions

- P0: none.
- P1: add a prompt to write a criterion for each failure path of a streaming response.
- P2: write the test before the code, also for a server unit. The agent wrote the U3 code first.
- P3: none.
- P4: reserve ids against the base counter, so parallel steps do not collide (backlog entry 0000697).

## Postmortems

- `plan/postmortems/2026-11-30-console-event-stream-headers.md`

Inherited failures: none

Retrospective: plan/retrospectives/0000641-local-web-console-2026-11-30.md

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-003) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 377 (run 46369564117) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 3 | 0 |
| docs | inline | 1 | 0 |
| unclassified | unclassified | 0 | 1 |
