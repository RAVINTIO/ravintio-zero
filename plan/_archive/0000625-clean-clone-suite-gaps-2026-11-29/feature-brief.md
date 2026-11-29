---
title: "Feature Brief - Clean-clone suites set up what they need"
summary: "Three suites fail in a clean clone and pass in the working tree. Each one sets up what it needs or skips with a named reason."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Clean-clone suites set up what they need

**Feature ID:** 0000625-clean-clone-suite-gaps

## Business Goal

The P3 clean-clone run fails three suites that pass in the working tree. `baseline-failures.mjs check` reports each as `new:`, so the agent proves each one inherited by hand. This step fixes the three suites so the clean-clone run reports no `new:` failure for them.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Clean-clone suite fixes | As a maintainer, I want each of the three suites to set up what it needs or skip with a named reason in a clean clone, so that the P3 clean-clone run reports no `new:` failure for them. | must-have | 1 |

## Waves

One wave.

## Source

Backlog entry 0000585, pulled in from the step 12 row.

## Scope Boundaries

### In Scope
- `test-0000037-req-004-remove-old-folder.sh` skips the `core.hooksPath` check with a named reason when the clone sets none.
- `test-0000318-req-004-merge-guard-pinned.sh` no longer fails on a stale `origin/initiative/0000312-guards-history-and-test-noise` ref.
- `test-0000450-req-004-report-format.sh` finds the repo root from its own path.
- One regression test per fix, in both test trees.

### Out of Scope
- A change to `merge-guard.mjs` or `baseline-failures.mjs`.
- A change to any other suite.

### Deferred
- Nothing deferred.

## Scenario Paths

- Happy path: a clean clone runs the three suites. Each passes or skips with a named reason, and `baseline-failures.mjs check` reports no `new:` line for them.
- First-run path: a fresh clone has no `core.hooksPath`, no local branches, and no setup. The suites pass or skip with no setup step.
- Error path: a suite meets a missing ref or an unset config. It skips that one check with a named reason, runs its other checks, and exits 0. A real regression in a check that still runs fails the suite.
- Cross-session continuity: the fixes live in committed test files. A resumed session finds them and the regression tests.

## Acceptance Criteria

- [ ] With no `core.hooksPath`, `test-0000037-req-004-remove-old-folder.sh` exits 0 and names the skip reason. With a value, the suite still asserts it.
- [ ] With a stale `origin/initiative/0000312-guards-history-and-test-noise` ref, `test-0000318-req-004-merge-guard-pinned.sh` exits 0. AC-1 and AC-2 still pin the hook.
- [ ] `test-0000450-req-004-report-format.sh` reads `docs/` from the repo root in a clean clone and exits 0.
