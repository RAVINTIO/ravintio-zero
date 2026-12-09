---
title: "Feature brief - 0000735-watcher-relays-every-event"
summary: "The watcher relays every phase event."
---
# Feature brief: The watcher relays every phase event

**Source:** backlog entry 0000687 (priority high), initiative 0000733 step 2.

## Problem

During initiative 0000613 the watcher printed no `event:` line for some build log lines of steps 3, 15, 16, and 20. Step 15's stop sat unreported for 13 minutes. The user is the coordinator who watches the run.

## Wanted outcome

- The watcher prints one `event:` line for each new `Complete:`, `Blocked:`, `Question:`, or `Resolved:` line in each running step's build log.
- The form of the line, with or without a list bullet, makes no difference.
- With four steps running at once, the watcher prints every event.

## Tests

- A fixture with four running steps, two of which write bulleted phase lines, prints every event once.
- A fixture step that appends `- P4 Ship: Blocked: ...` prints one event line.

## Suggested action

Reproduce the miss with a fixture that runs four steps at once. Find why the watcher skips the build log of a step. Fix that cause in `ravintio-zero/scripts/initiative-watch.mjs`.
