---
title: "Verification Report - 0000622-restart-refreshes-stale-worktree"
summary: "What the agent ran and observed for each acceptance criterion."
status: "active"
version: "0.1.0"
---
# Verification Report - 0000622-restart-refreshes-stale-worktree

The agent ran the real scripts against fixture repos. Each fixture holds a git repo, a bare origin, a stub `claude`, and a stub `gh`. Nothing reached the network.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 | Run the driver on a stale worktree | verified | The stub session started on the new initiative ref. The driver printed one `Refreshed:` line. |
| REQ-001 AC-2 | Run the driver on a worktree with its own commit | verified | The head stayed on the step commit. No `Refreshed:` line. |
| REQ-001 AC-3 | Run the driver where an untracked file blocks the fast-forward | verified | Exit 1, a `Blocked:` line for step 1, and no session. |
| REQ-002 AC-1 | Run the driver with a green archived PR and no `ready` file | verified | Exit 0, the queue ran for PR 77, one `Queued:` line, no `Resuming:` line, one `gh` call. |
| REQ-002 AC-2 | Run the driver with a failing, pending, missing, other-base, two-PR, empty, and failed lookup | verified | Each case exits 1 with the old stop line and never runs the queue. |
| REQ-002 AC-3 | Run the driver with a PR that holds `plan/current/build-log.md` | verified | Exit 1 with the old stop line and no queue run. |
| REQ-003 AC-1 | Run the watcher on a running step with no worktree log | verified | The heartbeat reads `step 1: no build log yet` and holds no phase. |
| REQ-003 AC-2 | Run the watcher on a worktree log at P1 | verified | The heartbeat names phase P1. |
| REQ-003 AC-3 | Run the serial watcher with archives of another and of the same feature | verified | The other archive gives `no build log yet`. The same-feature archive gives phase P4. |

Live check: the agent ran `initiative-watch.mjs --once` against the real run root. The heartbeat for step 9 named phase P3 from the step's own worktree log. No heartbeat borrowed an archived log.

Not verified: the live `gh` answer for a real PR. The stub gh matches the documented JSON fields `number`, `baseRefName`, `statusCheckRollup`, and `files`. This criterion is `not-verifiable` before a real step ends with no `ready` file.
