---
title: "Pull request body - 0000747"
summary: "The body of the step 14 pull request."
---
## Summary

- Ship Step 3 accepts the run's ADRs and indexes them before the docs check.
- Each live-run stop names one output of the work under test. P3 reads it before the stop passes.
- P2 runs its full suite in a clean clone. P3 reuses that run if `suite-reuse.mjs check` exits 0.

## Key decisions

- ADR 0386: reuse a suite run for an unmoved tree. The check skips `plan/current/`, and any failed condition exits 1.

## Validation results

- The last full local run in a clean clone passed 595 feature suites and 19 regression suites, before the base merge.
- After the base merge, the new suites and six related suites passed.
- The base merge renumbered ADR 0385 to 0386, and backlog entries 0000775 and 0000777 to 0000781 and 0000782.

## Test plan

- CI runs the full suite on Ubuntu and Windows.
- `test-0000747-req-001-002-ship-and-live-run-text.sh` and `test-0000747-req-003-suite-reuse.sh` cover the three requirements.

## Acceptance evidence

| Check | Result |
|-------|--------|
| Baseline on the base commit | 593 feature suites and 19 regression suites passed |
| Full suite on the last code commit | 595 feature suites and 19 regression suites passed |
| Self-correction cycles in P3 | 2 |
| Security | no critical or high finding |

- The step fixed security findings S-001, S-003, and part of S-002. Backlog entry 0000776 holds the open low findings. CI covers the two accepted ones.
- `suite-reuse.mjs` gave `reuse:` for a real P2 output on its tested commit, and `run:` on the moved branch.
- The first version refused every harness output, because of a trailer line. The step fixed that fault.
- The step could not verify the behaviour of an agent at a live-run stop, because it has no live run.

### Hook blocks

- `gate-write` blocked the first baseline call, which redirected output into the worktree. The next call had no redirect.
- `gate-write` blocked a reviewing subagent's attack fixture. Those experiments did not run.
- `block-forced-add` blocked a call whose test text held a `git add` line. The agent wrote the text with the Edit tool.
