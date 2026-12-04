# Build report - 0000630-marker-insert-position

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 2 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 1 |
| P3 Validate and Accept | 0 | primary | 23 |
| P4 Ship | 0 | primary | 1 |

## Parallelism

Every phase ran inline, because each unit was one small change.

## Self-corrections

None.

## Suggestions

- P3: the agent waited about 22 minutes for the baseline suite. A named fast baseline command would cut it. Step 21 of the initiative covers this.
- P4: the PR conflicted with the initiative branch on the ADR number and the living docs. The agent merged the branch and renumbered ADR 0363 to 0364.

## Postmortems

Postmortems: none

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

These fail on the base commit. Step 12 of the initiative fixes them.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 357 | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| code | inline | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000630-marker-insert-position-2026-11-29.md
