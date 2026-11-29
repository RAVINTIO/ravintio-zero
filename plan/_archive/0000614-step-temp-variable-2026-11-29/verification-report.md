---
title: "Verification Report - 0000614-step-temp-variable"
summary: "Each acceptance criterion, the method, the outcome, and the evidence."
---
# Verification Report - 0000614-step-temp-variable

The agent ran each new suite from `src/ravintio-zero/tests/` and from the mirror in `ravintio-zero/tests/`. The suites start the real driver with a stub claude. They run the real runner over a probe suite. They also run the real `make_workspace` functions with a `mktemp` that returns nothing.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Driver run with a stub claude | verified | The stub recorded `RAVINTIO_STEP_TMP` equal to `{worktree}/.t`. |
| REQ-001 AC-2 | Same run | verified | `TMPDIR` and `GIT_CEILING_DIRECTORIES` kept the same value. |
| REQ-002 AC-1 | Runner run with `RAVINTIO_STEP_TMP` and another `TMPDIR` | verified | The probe suite saw a `TMPDIR` below `RAVINTIO_STEP_TMP`. |
| REQ-002 AC-2 | Runner run with the variable unset and with a missing folder | verified | The probe saw a `ravintio_run_` folder outside the variable. The missing folder stayed missing. |
| REQ-003 AC-1 | Probe compares the two variables | verified | `GIT_CEILING_DIRECTORIES` equals `TMPDIR`. |
| REQ-003 AC-2 | Run folder inside a git worktree | verified | `git rev-parse` in a folder below it reported no repository. |
| REQ-004 AC-1 | Rule test on the standards and skill | verified | Both name `RAVINTIO_STEP_TMP`. |
| REQ-004 AC-2 | Rule test on the roadmap rule and ADR-0352 | verified | Both name the variable. The ADR names 0000614. |
| REQ-005 AC-1 | 19 `make_workspace` functions run with a failing `mktemp` | verified | Each run exits non-zero, prints a line that names `mktemp`, and does not reach its first step. |
| REQ-005 AC-2 | Same runs in a victim repo | verified | No commit, no new file, no `grep` call. Before the fix the same runs committed into the victim repo. |

The 19 suites that call `require_workspace` and `test-0000462-req-001` pass. No criterion is `not-verifiable`. CI runs the full suite, as the chart's decision row allows.
