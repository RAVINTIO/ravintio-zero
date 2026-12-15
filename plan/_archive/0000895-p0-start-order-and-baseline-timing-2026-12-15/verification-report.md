---
title: "Verification Report - 0000895-p0-start-order-and-baseline-timing"
summary: "Execution evidence for each acceptance criterion."
---
# Verification Report - 0000895-p0-start-order-and-baseline-timing

## What ran

The agent ran the scripts and suites in the worktree on the feature branch. No service started.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1, AC-2 | `assert_rule p0-start-sentinel` in `test-0000895-req-001-p0-text.sh` | verified | The rule names the three run files, the Write tool, and the whole-command failure. |
| REQ-001 AC-3 | Suites for features 0000631 and 0000632 | verified | Both pass. |
| REQ-002 AC-1, AC-2 | `build-log-check.mjs` on the real log with `plan/.run-mode` moved aside | verified | Exit 1 with `Run file missing: line 38 holds "Run mode:" and plan/.run-mode does not exist`. The file went back after the probe. |
| REQ-002 AC-3 | `build-log-check.mjs` on the real log with both files present | verified | No `Run file missing` line. The fixture suite also covers a log outside `plan/current/`. |
| REQ-003 AC-1 | `assert_rule` on `p0-start-baseline`, `piv-p3-test-step`, and `shp-assessment-contents` | verified | Each rule names the `Suite run:` line. |
| REQ-003 AC-2, AC-3 | Fixture suite `test-0000895-req-002-003-build-log-checks.sh` | verified | A malformed line gives a finding that quotes it. Well-formed lines give none. |
| REQ-004 AC-1 | `baseline-failures.mjs record -` on timestamped stdin | verified | Exit 0 and the baseline file lists `test-z.sh`. |
| REQ-004 AC-2 | Fixture suite `test-0000895-req-004-ci-baseline.sh` | verified | A timestamped log with no totals line exits 2 and writes no file. |
| REQ-004 AC-3 | `assert_rule p0-start-baseline` | verified | The rule names the CI log route and keeps the local run text. |

## Not verified

- A real CI log from GitHub Actions. The check reads a hand-built timestamped sample, as the plan assumed in A-002. The first step that uses the CI route confirms the format.
- The full local suite. The chart row for a full run leaves it to CI.
