---
title: "Verification Report - 0000741-new-plan-scan-causes"
summary: "Checks run and behaviour observed for the three new scan causes."
---
# Verification Report - 0000741-new-plan-scan-causes

## Coverage

| Requirement | Criterion | Test in `test-0000741-req-001-003-new-scan-causes.sh` |
|-------------|-----------|-------------------------------------------------------|
| REQ-001 | AC-1 | `REQ-001 AC-1` |
| REQ-002 | AC-1 | `REQ-002 AC-1` |
| REQ-003 | AC-1 | `REQ-003 AC-1` |
| REQ-003 | AC-2 | `REQ-003 AC-2` |
| REQ-003 | AC-3 | `REQ-003 AC-3`, cap and tree match |

## Checks

| Check | Result |
|-------|--------|
| The new suite and 24 impact suites in a clean clone of `HEAD` | 0 failed |
| `sync-installed.mjs --check` | exit 0 |
| `self-description-check.mjs` | exit 0 |
| `archetype-gates.mjs` | exit 0, no gates installed |
| `prose-check.mjs check` on the changed docs | exit 0 |
| Lint, typecheck, build | The repo declares none for these files |
| Library audit | No dependency change |
| Full suite | Not run locally, as the chart row on the tool time limit allows. CI runs it. |

The clean clone printed `OS gap: local macos, CI ubuntu, windows`.

## Execution evidence

The agent followed each new cause in a scratch clone.

| Criterion | Method | Observation | Outcome |
|-----------|--------|-------------|---------|
| REQ-001 AC-1 | Searched the suites that run the driver and print or filter the child environment | The search found `test-0000151-req-013-roadmap-telemetry-labels.sh` | verified |
| REQ-002 AC-1 | Searched for `assert_rule` with the two rule ids from entry 0000684 | The search found both missed suites, `0000519-req-002` and `0000383`, and two more | verified |
| REQ-003 AC-1 | Added a probe folder under `ravintio-zero/` and ran both named suites | Both suites exited 1 | verified |
| REQ-003 AC-2 | Added a README pack table row for the probe folder and reran | The check and both suites exited 0 | verified |
| REQ-003 AC-3 | Ran the new suite and the cap suites | The scan holds 25 lines and each suite passed | verified |
