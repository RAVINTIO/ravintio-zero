# Changelog (0000878-stop-lines-and-the-step-lifecycle, 13 Dec 2026)

**Feature:** Stop lines and the step lifecycle
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The stop reader and the status script accept a `Resolved:` line that starts with a time. Such a line now clears a stop.
- The driver ends a session at its `result` event. After a grace period of 5 seconds, it stops the child and its descendants. It resolves the step with code 0 unless the result has `is_error`.
- The status script names a step that wrote its result and has not exited.
- The validate skill names a limit for each wait on a detached suite.
- The watcher counts a `Complete:` or `Resolved:` line under its phase prefix and status, so a rewritten line prints no second event.
- The heartbeat names a `run-tests.sh` or `test-*.sh` process that runs in the step worktree.
- `docs/architecture-overview.md` and `docs/how-zero-works.md` describe the changes.

## Why

A timed `Resolved:` line left a step stopped. A leftover wait loop held a ready PR. The watcher repeated rewritten events and missed a suite in a worktree. The backlog entries 0000854, 0000866, and 0000869 asked for these fixes.

## Deviations

- Tests for REQ-005 and REQ-006 share one suite, as the plan says.
- No suite pinned changed text, so the pins unit changed nothing.
- The living docs unit logged RED after a first draft. The agent reverted the draft, saw the check fail, then redid it.

## Validation results

- Clean clone of `HEAD`: 644 feature suites and 19 regression cases passed.
- Security review: overall risk low, no critical or high finding. The agent accepts one low finding about pid reuse.
- `docs-check.mjs check` and `ship --base` both exit 0.

## Skipped phases

None.
