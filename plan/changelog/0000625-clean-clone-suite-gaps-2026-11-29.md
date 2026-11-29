# Changelog (0000625-clean-clone-suite-gaps, 29 Nov 2026)

**Feature:** Clean-clone suites set up what they need
**Version:** set by the merge queue at merge
**PR:** raised at ship

## What changed

- `test-0000037-req-004-remove-old-folder.sh` skips its `core.hooksPath` check with a named reason when the clone sets none.
- `test-0000318-req-004-merge-guard-pinned.sh` diffs `merge-guard.mjs` against a ref only when `PIN_BASE_REF` has a value. AC-1 and AC-2 still pin the hook.
- `test-0000450-req-004-report-format.sh` builds the repo root as `$ZERO_DIR/..`, so it reads `docs/` in a clean clone.
- Three new suites, `test-0000625-req-001`, `req-002`, and `req-003`, cover the fixes. Each lives in both test trees.

## Why

The P3 clean-clone run failed these three suites and passed them in the working tree. `baseline-failures.mjs check` reported each as `new:`, so the agent proved each one inherited by hand. Backlog entry 0000585 filed the gap.

## Deviations

- The entry offers a baseline entry if a fix is out of reach. Each fix was within reach, so the baseline gained nothing.
- The agent ran `U-001 suite fixes` inline and dispatched no subagent, because each suite change is small. A queue item merged the first plan three units into this one, because they shared one batch and one RED time.

## Validation results

- The three fixed suites, the three new suites, and the five impact suites pass.
- The P0 baseline run result is in the build report.

## Skipped phases

None.
