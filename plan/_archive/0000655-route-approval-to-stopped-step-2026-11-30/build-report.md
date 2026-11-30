# Build report - 0000655-route-approval-to-stopped-step

**Run speed:** standard

## Phases

| Phase | Agents | Tier | Wall clock | Parallel batches |
|-------|--------|------|-----------|------------------|
| P0 Discovery | 0 | primary | 3 min | 0 |
| P1 Plan | 0 | primary | 1 min | 0 |
| P2 Implement | 0 | primary | 51 min | 0 |
| P3 Validate and Accept | 0 | primary | 1 min | 0 |
| P4 Ship | 0 | primary | 1 min | 0 |

P2 wall clock is mostly the wait for the full pack suite. Six suites ran on the machine at once.

## Parallelism

The step ran no subagent. Every unit applied agreed text to one file, so no unit gained from a subagent. Two units could share batch 1, and the agent ran them in order.

## Self-corrections

None in P3. The P0 and P1 hooks rejected 6 artifact commits for sentence length or passive voice. The agent fixed each at once. All were avoidable by checking prose before the commit.

## Improvement suggestions

- P0: the baseline-command script was missing on the branch. The step merged the initiative branch before it could start the baseline. A driver that cuts the branch from the initiative tip avoids this.
- P0: the first baseline launch used a subshell in the background, which the start rule forbids. The run still finished.
- P2: the mark script needs a RED line before Done. A unit that shares a test with another unit has no RED of its own.

## Inherited failures

Inherited failures: none

Postmortems: none
## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 0 | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 403 (run 46344424562) | 420 | ok |

Breaches: 0. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 2 | 0 |
| test | inline | 1 | 0 |

Retrospective: plan/retrospectives/0000655-route-approval-to-stopped-step-2026-11-30.md
