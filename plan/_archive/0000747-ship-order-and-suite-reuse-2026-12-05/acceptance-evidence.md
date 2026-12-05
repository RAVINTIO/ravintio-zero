---
title: "Acceptance Evidence - Ship order and one full suite run"
summary: "The evidence of step 14 for the pull request."
status: "active"
version: "0.1.0"
---
# Acceptance Evidence - Ship order and one full suite run

## Checks

| Check | Result |
|-------|--------|
| Full suite in a clean clone of the last code commit | 595 feature suites and 19 regression suites passed, 0 failed |
| Baseline on the base commit | 593 feature suites and 19 regression suites passed, 0 failed |
| Pack mirror, prose, docs, and archetype checks | passed |
| Self-correction cycles in P3 | 2 |

Later commits change only files under `plan/`. The local run was on macOS. CI runs Ubuntu and Windows.

## Security

No critical or high finding. The step fixed S-001, S-003, and part of S-002. Backlog entry 0000776 holds the rest of S-002 and S-004 to S-006. The step accepts S-007 and S-008, because CI runs the full suite on the pull request head.

## Execution evidence

- `suite-reuse.mjs` gave `reuse:` for the real P2 output in a clone of its tested commit.
- It gave `run:` for the same output on the moved branch, and `run:` for an output with no head line.
- It refused every harness output at first, because of the harness trailer line. The step fixed that fault and added cases for it.
- The ship docs check failed on ADR 0386 while the decisions index held no row. The new ship order adds the row first.
- Not verifiable: the behaviour of an agent at a live-run stop. The step has no live run.

## Hook blocks

- `gate-write` blocked the first baseline call, which redirected output into the worktree. The next call had no redirect.
- `gate-write` blocked a reviewing subagent's attack fixture. Those experiments did not run.
- `block-forced-add` blocked a call whose test text held a `git add` line. The agent wrote the text with the Edit tool.

## Docs edit pass

One cycle on ADR 0386, `docs/how-zero-works.md`, both `tests/README.md` copies, and the changelog. `prose-check.mjs` exit 0.
