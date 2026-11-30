# Changelog (0000659-activate-waits-for-first-check, 30 Nov 2026)

**Feature:** Activation waits for the first CI check
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `initiative-activate.mjs` polls `gh pr checks {n} --json name --jq length` until the activation PR shows a check. It then watches the checks as before.
- If no check appears before the limit, the script prints `I-B Activate: Blocked:` with the PR number and the limit, and merges nothing.
- `RAVINTIO_ACTIVATE_CHECK_WAIT` sets the limit in seconds, default 120. `RAVINTIO_ACTIVATE_CHECK_POLL` sets the gap, default 5.
- Rule `coord-activate-command` and the architecture overview describe the wait. ADR-0368 records the decision.
- Two new suites cover the change. The fake `gh` in two activate suites now lists a check.

## Why

The script watched checks at once after it opened the PR. If CI failed to start, the watch returned early and the script merged. A consumer repo met this on its activation PR. Backlog entry 0000652 filed the gap.

## Deviations

- The agent ran units U1 to U3 inline and dispatched no subagent, because each unit is one small change.
- The agent filed backlog entry 0000687 for the billing failure message. It is a deferred part of entry 0000652.

## Validation results

- The full suite passed in a clean clone: 550 feature suites and 19 regression suites, with no failure.

## Skipped phases

None.
