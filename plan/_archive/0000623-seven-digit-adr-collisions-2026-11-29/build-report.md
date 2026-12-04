# Build report - 0000623-seven-digit-adr-collisions

**Run speed:** standard

## Phases

| Phase | Agents | Model tier | Wall clock (minutes) |
|-------|--------|------------|----------------------|
| P0 Discovery | 0 | primary | 0 |
| P1 Plan | 0 | primary | 0 |
| P2 Implement | 0 | primary | 2 |
| P3 Validate and Accept | 0 | primary | 24 |
| P4 Ship | 0 | primary | not recorded |

## Parallelism

None used. The plan held one requirement and two dependent units, so no batch could run in parallel.

## Self-corrections

None in the code. In P3 a build-log edit script matched a table separator and damaged two phase blocks. The agent repaired them before ship. The marker script also wrote markers after the phase block. Step 17 of the initiative fixes that.

## Improvement suggestions

- P2: the new test world needs a `.gitkeep` in `docs/adr/`, because git drops an empty folder on checkout.
- P3: edit a build-log block by its heading and the next `### ` heading.

## Postmortems

Postmortems: none

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

Step 12 of initiative 0000613 fixes all three, so the agent files no backlog entry.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 401 (run 46315924750) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000623-seven-digit-adr-collisions-2026-11-29.md
