# Build report - 0000734-eval-scores-own-run

**Run speed:** standard

## Phases

| Phase | Agents | Wall clock | Notes |
|-------|--------|------------|-------|
| P0 | 1 | 4 min | Light track, self-confirmed. One cheaper-tier agent read the Claude Code docs. |
| P1 | 0 | 1 min | Inline. One ADR. |
| P2 | 0 | 67 min | Two inline units. Most of the time was the baseline run and the full run. |
| P3 | 2 | 39 min | Security review and docs edit pass at the primary tier. The clean-clone suite ran about 38 minutes. |
| P4 | 0 | 1 min | The block closed before the PR. CI took 464 seconds, and 476 seconds after the merge. |

## Parallelism

The two P3 agents ran at once beside the clean-clone suite. The two P2 units ran in order, because the docs unit describes the finished runner. The baseline run and the P2 full run overlapped.

## Self-corrections

- The P3 security review led to one cycle across REQ-001, REQ-002, and REQ-003. A plan that listed the abuse cases of a brief process could have avoided it.
- The PR conflicted after the first archive, because a sibling step merged. The step restored the run, merged, and renumbered its ids. The step could not avoid it.
- The step removed its own rename suite entry as a duplicate of entry 0000760.

## Hook blocks

- `gate-write` blocked a command that wrote a scratch script under `.t/`. The agent made the edits with the edit tools.
- `block-forced-add` blocked a command that passed a path to `git add` in a variable. The agent wrote this report with the Write tool and staged literal paths.

## Improvement suggestions

- P2: a full run in a step worktree can fail on a clone under `.t/`. Entry 0000760 covers it.
- P3: run the security review before the full suite. Filed as entry 0000769.

Postmortems: `plan/postmortems/2026-12-05-eval-runner-isolation-gaps.md` and `plan/postmortems/2026-12-05-eval-pr-conflict-after-archive.md`

Inherited failures: none

## Workflow governance

| Metric | Value | Threshold | Result |
|--------|-------|-----------|--------|
| Rework loops per requirement (highest) | 1 (REQ-001) | 2 | ok |
| `Blocked:` stops | 0 | 1 | ok |
| Mid-pipeline design changes | 0 | 1 | ok |
| Human corrections at gates | 0 | 2 | ok |
| Longest CI run (seconds) | 476 (run 47472514292) | 420 | breach |

Breaches: 1. The gate reports and does not block. Counts come from marker lines only.

## Dispatch by class and tier

| Class | Tier | Units | Rework |
|-------|------|-------|--------|
| content | inline | 2 | 0 |
| unclassified | unclassified | 0 | 3 |

Retrospective: plan/retrospectives/0000734-eval-scores-own-run-2026-12-05.md
