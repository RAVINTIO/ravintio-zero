---
title: "Backlog Entry: 0000672 - The watcher never reports an archived log as a running step"
summary: "With no build log in a step worktree, initiative-watch.mjs reads the newest archived build log and reports its phase and age as the running step's."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000672 - The watcher never reports an archived log as a running step

**Source feature:** none (human request)

**Source phase:** I-C Run

**Deferral source:** human request on 2026-11-29, initiative 0000613

**Date filed:** 2026-11-29

---

## Problem

At 09:02 on 2026-11-29, the driver of initiative 0000613 started steps 1, 2, 4, and 13. No step worktree held `plan/current/build-log.md` yet. The watcher printed this heartbeat:

`I-C Run: heartbeat: step 13, phase P4, last "| Phases skipped | none |", last change 3358 minutes ago`

Step 13 was in P0. The line came from the newest build log in `plan/_archive/`, which belongs to a step of initiative 0000544. `ravintio-zero/scripts/initiative-watch.mjs` falls back to that folder when no current build log exists (lines 25 and 205).

## Wanted outcome

- In concurrent mode, the watcher reads only `plan/.initiative-worktrees/step-{n}/plan/current/build-log.md` for a running step.
- If that file does not exist, the heartbeat says `step {n}: no build log yet` and names no phase.
- The archive fallback stays only for the serial path, and only for an archived log of the same feature id as the running step.

## Tests

- A fixture with a running step, no worktree build log, and an archived log of another feature prints `no build log yet`. The output names no phase.
- A fixture with a worktree build log at P1 prints phase P1.

## Why Deferred

The driver held the lock when the human asked for it. The coordinator queued it for step 9.
