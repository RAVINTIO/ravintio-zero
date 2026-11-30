---
title: "Backlog Entry: 0000687 - The watcher relays every phase event of every running step"
summary: "During initiative 0000613 the watcher relayed no phase or Blocked lines for steps 3, 15, 16, and 20, but relayed every line for steps 5, 6, 9, and 12."
status: "open"
priority: "high"
theme: "initiative"
---
# Backlog Entry: 0000687 - The watcher relays every phase event of every running step

**Source feature:** none (human request)

**Source phase:** I-C Run

**Deferral source:** human request on 2026-11-29, initiative 0000613

**Date filed:** 2026-11-29

---

## Problem

On 2026-11-29 the driver of initiative 0000613 ran four steps at once. `ravintio-zero/scripts/initiative-watch.mjs` printed no `event:` line for these build log lines:

| Step | Lines missed |
|------|--------------|
| 3 | `Complete: P0` to `Complete: P2`, 20:21 to 20:23 |
| 15 | `P4 Ship: Blocked:` at 21:13 |
| 16 | `Complete: P0` to `Complete: P3`, 19:26 to 20:02 |
| 20 | `Complete: P0` to `Complete: P3`, 19:27 to 20:02 |

The watcher relayed every phase line for steps 5, 6, 9, and 12 in the same run. The coordinator found each miss only from the heartbeat or the step's final reply. Step 15's stop sat unreported for 13 minutes.

Each missed step writes its phase lines as list items, such as `- Complete: P0 (...)`. Each relayed step writes them with no bullet. The event regex at line 308 matches both forms, so the cause lies elsewhere. The coordinator did not find it.

## Wanted outcome

- The watcher prints one `event:` line for each new `Complete:`, `Blocked:`, `Question:`, or `Resolved:` line in each running step's build log.
- The form of the line, with or without a list bullet, makes no difference.
- With four steps running at once, the watcher prints every event.

## Tests

- A fixture with four running steps, two of which write bulleted phase lines, prints every event once.
- A fixture step that appends `- P4 Ship: Blocked: ...` prints one event line.

## Suggested Action

Reproduce the miss with a fixture that runs four steps at once. Find why the watcher skips the build log of a step, then fix that cause in `ravintio-zero/scripts/initiative-watch.mjs`. The change stays in the driver lane.

## Why Deferred

The driver had stopped for a setup rerun when the human asked. The coordinator queued it for step 34, the next pending step in the driver lane.
