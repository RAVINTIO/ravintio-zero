# Build report - 0000625-clean-clone-suite-gaps

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 1 |
| P2 Implement | 0 | primary | 4 |
| P3 Validate and Accept | 1 | primary | 27 |
| P4 Ship | 0 | primary | 1 |

## Parallelism

P3 ran one agent. Every other phase ran inline, because each unit was one small suite fix.

## Self-corrections

None.

## Suggestions

- P2: a plan that builds several units in one inline batch gets one shared RED time. Backlog entry 0000681 covers a plan rule.
- P4: the closing steps waited on two fixes to check 10, so ship stopped twice. Step 15 of the initiative fixed check 10.

## Postmortems

- `plan/postmortems/2026-11-29-inline-batch-shared-red-time.md`
- `plan/postmortems/2026-11-29-suite-src-copy-root-depth.md`

## Inherited failures

- `test-0000037-req-004-remove-old-folder.sh`
- `test-0000318-req-004-merge-guard-pinned.sh`
- `test-0000450-req-004-report-format.sh`

These fail on the base commit. This run fixes the suite path gaps behind them.

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 371 (run 46319453968) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 1 | 0 |
| docs | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000625-clean-clone-suite-gaps-2026-11-29.md
