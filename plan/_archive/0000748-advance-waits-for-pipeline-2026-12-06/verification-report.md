---
title: "Verification Report - 0000748-advance-waits-for-pipeline"
summary: "What the agent ran and observed for each acceptance criterion."
status: "active"
version: "0.1.0"
---
# Verification Report - 0000748-advance-waits-for-pipeline

## What ran

The agent ran each new script from the repo root against real GitHub and real git. The suites ran in a clean clone of `62f63f4f`. The earlier closed PR of step 12 supplied a real run list.

## Criteria

| Requirement | Method | Outcome | Evidence |
|-------------|--------|---------|----------|
| REQ-001 AC-1 | CLI against `gh run list` for branch `feat/0000745-late-reply-test-marker` and its head sha | verified | exit 0, `pipeline-wait: passed: 3 workflow run(s) finished` |
| REQ-001 AC-2 | CLI with a sha that has no run, limit 3 seconds | verified | exit 1, `timed out: no run of workflow RAVINTIO Strict Pipeline for the commit` |
| REQ-001 AC-3 | Suite with a fake `gh` that reports a failed run | verified | `test-0000748-req-001-002-pipeline-wait.sh`, 188 assertions pass |
| REQ-002 AC-1 | Suite with a missing `gh`, a failing `gh`, and non-JSON output | verified | the same suite |
| REQ-002 AC-2 | CLI with `--sha abc` | verified | exit 2, `--sha needs 40 hex characters` |
| REQ-002 AC-3 | Suite with an older cancelled run and a newer success run | verified | the same suite |
| REQ-003 AC-1 | Suite runs activation with a failing wait | verified | `test-0000748-req-003-activate-wait.sh`: exit 1, no merge call |
| REQ-003 AC-2 | The same suite with a passing wait, and with no pipeline workflow | verified | exit 0 and one merge call in both worlds |
| REQ-003 AC-3 | `test-0000748-req-003-005-006-text.sh` reads the rules | verified | rule anchors and both pack trees match |
| REQ-004 AC-1 | Suite builds a merge commit and a merge in progress with one ADR number | verified | `renumbered: adr 0301 -> 0302`, rename staged |
| REQ-004 AC-2 | The same suite, with no shared number | verified | `renumbered: none`, tree unchanged |
| REQ-004 AC-3 | CLI at the real repo `HEAD`, which is no merge | verified | exit 2, `HEAD is not a merge commit and no merge is in progress` |
| REQ-005 AC-1 and AC-2 | Text suite | verified | rules name the command and the conflict fix |
| REQ-005 AC-3 | Text suite builds a real index conflict, takes one side, and runs `backlog-index.mjs` | verified | `backlog-index.mjs --check` exits 0 |
| REQ-006 AC-1 to AC-3 | `test-0000748-req-006-007-rename-title.sh` and the real chart | verified | stale title exits 1 with the `Blocked:` line. The real `check --step 15` exits 0 with no item. |
| REQ-007 AC-1 to AC-3 | The same suite | verified | empty, repeated, list-marked, destination-less, and unreadable chart cases pass |

## Not verifiable

- The full activation path against a real repo with a pipeline workflow. The suite uses a fake `gh`. The first real activation after delivery exercises it.
