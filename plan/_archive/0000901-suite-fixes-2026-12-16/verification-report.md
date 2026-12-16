---
title: "Verification Report - 0000901-suite-fixes"
summary: "Observed behaviour for each acceptance criterion."
status: "active"
version: "0.1.0"
---
# Verification Report - 0000901-suite-fixes

Nothing needed a running service. Each row names a script that ran and what it showed.

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1 | The rename suite with a copy under `.t/`, run by `test-0000901-req-001-005-suite-fixes.sh` | verified | exit 0 |
| REQ-001 AC-2 | The rename suite with a live probe file, run by `test-0000901-req-001-005-suite-fixes.sh` | verified | exit 1 |
| REQ-002 AC-1 | The handoff suite run directly in the step worktree, variable unset | verified | 42 passed, 0 failed |
| REQ-003 AC-1, AC-2 | Guard search over both trees and a fixture | verified | no match in either tree, fixture named |
| REQ-004 AC-1, AC-2 | Guard search over both trees and a fixture | verified | no match in either tree, fixture named |
| REQ-005 AC-1 | The guard suite in a clean clone under `/private/var/folders` | verified | 138 passed, 0 failed |
| REQ-005 AC-2 | Listing of the home folder after that run | verified | no `.ravintio-gw842-` folder |
| REQ-006 AC-1 to AC-3 | `test-0000901-req-006-scan-record-causes.sh` | verified | both sentences present, 25 lines |

The step made no manual probe file under `.t/`, because `gate-write` refused the write. The suite run covers that case.
