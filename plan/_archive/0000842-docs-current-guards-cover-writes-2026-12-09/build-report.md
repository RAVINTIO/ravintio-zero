# Build report - 0000842-docs-current-guards-cover-writes

**Run speed:** standard

| Phase | Agents | Tier | Wall clock (minutes) |
|-------|--------|------|----------------------|
| P0 Discovery | 0 | primary | 1 |
| P1 Plan | 0 | primary | 5 |
| P2 Implement | 6 | primary (sonnet, high) | 68 |
| P3 Validate and Accept | 0 | primary | 32 |
| P4 Ship | 0 | primary | not recorded past the PR step |

## Parallelism

- P2 ran six units in one batch. The seventh and eighth units ran later because each depended on earlier output.
- The 25 minute clean-clone suite ran in the background while verification and the security review ran.

## Self-corrections

- `test-0000635-req-003`: avoidable. The paragraph split moved a finding out of a fixed line window. A check of the suites that read `docs/architecture-overview.md` before the split avoids it.
- `test-0000753-req-001`: avoidable. A rule edit changes its trace hash. A scan for the edited rule anchor in the trace file at plan time avoids it.

## Improvement suggestions

- P2: list the suites that read each doc in the unit's test impact scan, so a doc rewrite names them.
- P3: the full suite ran twice, once in P2 and once in a clean clone. The reuse check needs a `Suite output:` line in the P2 log.

Inherited failures: `test-0000151-req-014-chart-clarity-and-dependency-stop.sh` fails in the step worktree only, because the ignored `.claude/skills` copy is stale. Offer a backlog entry to refresh that copy on a restart.

Postmortems: none
## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 0 | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| unclassified | unclassified | 8 | 0 |
Retrospective: plan/retrospectives/0000842-docs-current-guards-cover-writes-2026-12-09.md
