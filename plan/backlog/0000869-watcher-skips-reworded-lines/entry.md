---
title: "Backlog Entry: 0000869 - The watcher skips reworded lines and sees worktree suites"
summary: "The watcher relays a reworded build log line as a new event, and the heartbeat misses a suite run inside the worktree."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000869 - The watcher skips reworded lines and sees worktree suites

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-09

**Source retrospective:** `plan/retrospectives/0000733-high-and-medium-backlog-initiative-2026-12-09.md`

---

## Problem

- On 2026-12-06, step 19 reworded its `Resolved:` line and its cleanup line. The watcher relayed each wording as a new event, four times between 13:06 and 13:09. Step 20 rewrote its P4 `Complete:` time, and the watcher relayed P4 again at 15:34.
- On 2026-12-09 from 06:57 to 07:29, step 22 ran `run-tests.sh` in its worktree. The heartbeat printed no `suite running` part. It named a suite only when the run used a clean clone.

## Wanted outcome

- The watcher relays a phase event once for each step and phase. A changed time or wording on the same event prints nothing.
- The heartbeat names a suite run in the worktree as well as one in a clean clone.

## Tests

- A suite rewrites a `Complete:` line with a new time and checks that the watcher prints no second event.
- A suite starts `run-tests.sh` in a step worktree and checks the heartbeat.

## Why Deferred

The coordinator found it during steps 19 to 22. The repeats caused no wrong action.
