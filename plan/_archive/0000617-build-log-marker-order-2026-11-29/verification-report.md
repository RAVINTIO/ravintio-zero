---
title: "Verification Report - 0000617-build-log-marker-order"
summary: "Execution evidence for each acceptance criterion."
---
# Verification Report - 0000617-build-log-marker-order

The agent ran `build-log-check.mjs` on constructed logs and on archived logs. It started no service.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1: three units at one time fail | Ran the check on a fixture log | verified | Exit 1. Two `Batched markers` findings named U-1, U-2, and U-3 with line numbers. |
| REQ-001 AC-2: two units at one time pass | Ran the check on a fixture log | verified | No `Batched markers` line. |
| REQ-001 AC-3: a fenced example has no finding | Ran the check on a fixture log | verified | No `Batched markers` line. |
| REQ-002 AC-1: a RED before its start fails | Ran the check on a fixture log | verified | Exit 1. The finding named U-1 and line 37. |
| REQ-002 AC-2: a RED after its start passes | Ran the check on a fixture log | verified | No `Backdated RED` line. |
| REQ-002 AC-3: a unit with no start line passes | Ran the check on a fixture log | verified | No `Backdated RED` line. |
| REQ-003 AC-1: a Complete before its artefacts fails | Ran the check in a temporary git repository | verified | Exit 1. The finding named P4 and line 59. |
| REQ-003 AC-2: a Complete after its artefacts passes | Ran the check in a temporary git repository | verified | No `Early Complete` line. |
| REQ-003 AC-3: a phase with no artefact commit passes | Ran the check in a temporary git repository | verified | No `Early Complete` line. |
| REQ-004 AC-1: an archived clean log has no new finding | Ran the check on a copy of the 0000583 log outside git | verified | 0 lines matched `Batched`, `Backdated`, or `Early Complete`. |

Extra observations:

- The check on the archived 0000580 log printed two `Batched markers` findings for U-001 to U-004. The log batches those units.
- The check on the 0000583 log took 0.16 seconds. NFR-002 asks for under 2 seconds.
- The check on this run's own log printed no finding from checks 11 to 13.
- Suites that name the check passed: 0000248, 0000358, 0000386, 0000392, 0000487, 0000575, 0000576, and 0000580.
