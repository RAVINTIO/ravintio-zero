---
title: "Verification Report - 0000745-late-reply-test-marker"
summary: "Execution evidence for REQ-001."
status: "active"
version: "0.1.0"
---
# Verification Report - 0000745-late-reply-test-marker

## What ran

- The suite `test-0000320-req-004-final-reply-prefix.sh`, which starts the real reply prefix hook with Node 26.12.0 on macOS.
- A loop of 20 suite runs with 10 busy Node processes, while the baseline full suite ran on the same machine.
- One run with the late reply removed by a temporary edit of the suite. The agent reverted the edit.

## Results by criterion

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1: the reply arrives after the first read | Ran the suite | verified | The hook warned and logged the late reply. The marker held 2 reads. |
| REQ-001 AC-2: a missing reply ends within the bound | Ran the suite | verified | The hook exited 0 with no warning. The marker held 5 reads. |
| REQ-001 AC-3: the suite is stable under load | Loop under load | verified | 20 runs passed and 0 failed in 196 seconds. |
| Brief: with the late reply removed, the assertions fail | Temporary edit | verified | The suite exited 1 in 7 seconds. 3 late reply assertions failed and 38 passed. |
| Brief: the installed copy matches the source | `sync-installed.mjs --check` and `cmp` | verified | Both exited 0. |
| Brief: the full suite passes in CI | CI on the PR | not-verifiable | CI runs after the PR exists. The step waits for it before `ready`. |

## Non-functional requirements

- NFR-001: 20 passes in 20 runs.
- NFR-002: the diff against the initiative branch changes no file under `hooks/`.

## Limits

- The load check ran on macOS only. CI covers Linux.
