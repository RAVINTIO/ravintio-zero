---
title: "Verification report - 0000840-driver-watcher-report-stops"
summary: "What the agent ran and observed for each acceptance criterion."
---
# Verification report - 0000840-driver-watcher-report-stops

## Method

The agent ran each changed script against the real repo where it could, and ran each requirement's suite through the runner. The suites build fixture worlds with stub `gh`, `ps`, and session scripts.

## Criteria

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1 to AC-3: stopped step output | `test-0000840-req-001-status-stopped-step.sh` | verified | Suite passes. The real status run prints `stopped 0` in the counts line and `no live stops`. |
| REQ-002 AC-1 to AC-3: recorded stop | `test-0000840-req-002-status-recorded-stop.sh` | verified | Suite passes, including the malformed and symlinked record worlds. |
| REQ-003 AC-1 to AC-3: heartbeat last event | `test-0000840-req-003-heartbeat-last-event.sh` | verified | Suite passes for a filled log, a log with no summary, and a log with no event line. |
| REQ-004 AC-1 to AC-3: running suite | `test-0000840-req-004-heartbeat-running-suite.sh` | verified | Suite passes with a stub `ps` and checks the skill rule. |
| REQ-005 AC-1 to AC-3: stop before the build log | The driver suite and the watcher suite | verified | A stub session that ends on `Question:` writes the record. The watcher prints one `stop:` event. |
| REQ-006 AC-1 to AC-3: wait on a conflict | Suite, and a real run with a stub `gh` that reads `CONFLICTING` | verified | Output `pipeline-wait: conflict: PR #7 conflicts with its base`, exit 2. |
| REQ-007 AC-1 to AC-3: record hardening | `test-0000840-req-007-stop-record-hardening.sh` | verified | Suite passes, including 20,000 unclosed comment lines and a 5 MB log. |
| REQ-008 AC-1 to AC-3: resume and binding | `test-0000840-req-008-resume-and-binding.sh` | verified | Suite passes. A session with no record counts. |
| REQ-009 AC-1 to AC-3: suite slots | `test-0000840-req-009-suite-slots.sh` | verified | Suite passes. The driver passes `RAVINTIO_SUITE_SLOTS` to each step. |
| REQ-010 to REQ-013: resolver | Four suites, and a real import of `shared-files.mjs` | verified | `SHARED_DOCS` holds the three approved files and `isShared('docs/how-zero-works.md')` is false. |

## Notes

- The counts line keeps `running` as the total and appends `stopped {s}`, because three existing suites pin `running {u}`. The agent updated REQ-001 to match.
- Resolver units ran their RED steps close together. The `RED:` times differ by at least 6 seconds.
