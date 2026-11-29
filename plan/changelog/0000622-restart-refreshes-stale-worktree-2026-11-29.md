# Changelog (0000622-restart-refreshes-stale-worktree, 29 Nov 2026)

**Feature:** Restarted step refreshes a stale worktree
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- The driver fast-forwards a reused step worktree onto the initiative ref before it restarts the step. It skips a worktree that holds a commit of its own. It stops with `I-C Run: Blocked:` if git refuses (0000599).
- The driver queues an open, green, archived step PR when the step session ended with no `ready` file. It writes `ready` and prints `I-C Run: Queued:` (0000674, ADR-0362).
- The watcher reads only the running step's own build log. It prints `step {n}: no build log yet` when none exists (0000675).
- The roadmap standards and the architecture overview state the three rules. Three suites cover them, and two watcher suites have updated pins.
- Backlog entry 0000673 holds the merge queue stale check gap that 0000599 also named.

## Why

A restarted step ran on an old chart. A finished step with no `ready` file stopped initiative 0000613 for about five hours. The watcher showed another step's phase.

## Deviations

- The agent ran the three units inline and dispatched no subagent, because each unit is one small change.
- The agent updated the `heartbeat: step N,` pins in two watcher suites, because the new no-log heartbeat reads `heartbeat: step N:`.

## Validation results

- The three new suites pass, and the impact suites pass. `test-0000555-req-002-driver-pause.sh` fails on the base commit too.
- The full suite result is in the build report.

## Skipped phases

None.
