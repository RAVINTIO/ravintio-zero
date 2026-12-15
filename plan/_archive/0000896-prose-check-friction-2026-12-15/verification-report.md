---
title: "Verification Report - Prose check friction"
summary: "Each acceptance criterion with its method, outcome, and observation."
status: "active"
version: "0.1.0"
---
# Verification Report - Prose check friction

**Feature:** 0000896-prose-check-friction

## What ran

The step ran the suites through `run-tests.sh` and the scripts from the repo root. No server started.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1: five texts hold the command | `test-0000896-req-001-002-text.sh` | verified | 13 of 13 assertions pass |
| REQ-001 AC-2: frozen lines kept | `test-0000151-req-011-orchestrator-references-split.sh` | verified | exit 0 |
| REQ-001 AC-3: cap kept | `test-0000877-req-004-plan-free-lines.sh` and the cap suites | verified | exit 0 after the plan sentence moved to the last line |
| REQ-002 AC-1: fence named | `assert_rule p0-start-decisions` | verified | rule holds "text fence" and "25 words" |
| REQ-002 AC-2: check 9 reads the fence | fixture build log with a 27-word fenced line | verified | no `Decisions:` finding |
| REQ-002 AC-3: prose check skips the fence | `prose-check.mjs check --root` on the fixture | verified | exit 0, and a bare line still fails |
| REQ-003 AC-1 and AC-2: wording rules | `test-0000896-req-003-fork-wording.sh` | verified | rule `rm-decisions-steps` holds both |
| REQ-003 AC-3: no skip | same suite | verified | a passive `Decision applied` line fails |
| REQ-004 AC-1 to AC-3: one sentence function | `test-0000896-req-004-005-shared-rules.sh` | verified | 24, 25, 26, and 21 word cases match, and the ordered item limit of 20 holds |
| REQ-005 AC-1 and AC-2: one passive function | same suite | verified | shared forms match, and extra forms stay with their check |
| REQ-005 AC-3: no count rises | `prose-check.mjs check` and `diff --base` | verified | both exit 0 |

## Checks

- Affected suites: 176 ran. Three failed on the plan skill line pin, and the step fixed the cause. One passed on rerun.
- The baseline run on the base commit passed 668 feature suites and 19 regression suites.
- CI runs the full suite on the branch head, as the chart decision row says.
