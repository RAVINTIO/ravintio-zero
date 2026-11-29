# Build report - 0000624-setup-ignores-initiative-ack

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) | Parallel batches |
|-------|--------|------|----------------------|------------------|
| P0 Discovery | 0 | primary | 0 | 0 |
| P1 Plan | 0 | primary | 1 | 0 |
| P2 Implement | 0 | primary | 3 | 0 |
| P3 Validate and Accept | 1 | primary | 24 | 0 |
| P4 Ship | 0 | primary | 8 | 0 |

## Parallelism

The run used no parallel batch. Units U-001 and U-002 ran inline, because each is one small change and U-002 depends on U-001. The docs edit pass ran as one subagent.

## Self-corrections

None logged. Three retries cost one call each: the `gate-write` hook blocked a `cd` in a write command, `block-forced-add` blocked a variable in a `git add`, and the commit-time prose check flagged one passive phrase. All three were avoidable.

## Improvement suggestions

- P0: the baseline suite took about 28 minutes in the background and set the P3 wall clock. The chart row that leaves the full run to CI could also cover the P0 baseline.
- P3: a step session cannot know before it writes that `gate-write` rejects a `cd` in a command that writes artifacts. The step 37 widening in the chart addresses this.

## Postmortems

Postmortems: none

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of the initiative fixes all three. No backlog entry is needed.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 396 (run 46266901303) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000624-setup-ignores-initiative-ack-2026-11-29.md
