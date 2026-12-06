---
title: "Verification Report - 0000740-restart-merges-initiative-tip"
summary: "All 8 criteria behaved as written when the driver restarted a step in a real git fixture."
status: "active"
version: "0.1.0"
---
# Verification Report - 0000740-restart-merges-initiative-tip

## How the agent ran the software

The agent ran `initiative-run.mjs` from the pack in a fixture repo. Each case builds a bare origin, a root repo, a step worktree on `feat/0000051-s1`, and a stub `claude` that records its start head. A `running` file with no `ready` file makes the driver restart the step. The agent ran the suite with the runner and read the driver output and the commit history of each case.

## Criteria

| Criterion | Trigger | Observed | Test | Outcome |
|-----------|---------|----------|------|---------|
| REQ-001 AC-1 | own commit, tip moved | `Merged:` line, tip and own commit in the session head | `test-0000740-req-001-restart-merge.sh` | verified |
| REQ-001 AC-2 | no own commit, tip moved | `Refreshed:` line, head equals tip | `test-0000740-req-001-restart-merge.sh` | verified |
| REQ-001 AC-3 | head holds the tip | no `Refreshed:` or `Merged:` line | `test-0000740-req-001-restart-merge.sh` | verified |
| REQ-002 AC-1 | both sides change `plan/backlog/.next-id` | counter holds the higher value in the session head | `test-0000740-req-001-restart-merge.sh` | verified |
| REQ-002 AC-2 | both sides add backlog entry 0000020 | step entry renumbered to 0000021, tip entry keeps its id | `test-0000740-req-001-restart-merge.sh` | verified |
| REQ-003 AC-1 | both sides change `src.txt` | exit 1, `Blocked:` line names `src.txt` | `test-0000740-req-001-restart-merge.sh` | verified |
| REQ-003 AC-2 | the same case | no `MERGE_HEAD`, head equals the own commit, no session | `test-0000740-req-001-restart-merge.sh` | verified |
| REQ-003 AC-3 | `COORDINATOR_MERGE_BIN` names a missing file | exit 1, `Blocked:` line, no session | `test-0000740-req-001-restart-merge.sh` | verified |

## Not observed

- A restart in a live initiative run with a real `claude` session: unverified (docs only). The fixture uses a stub session.
- A restart with uncommitted tracked changes: observed by reading `coordinator-merge.mjs`. It exits 1 and the driver stops. Filed as backlog 0000827.
