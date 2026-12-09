---
title: "Backlog Entry: 0000825 - The watcher heartbeat shows the last event, not the last line"
summary: "The heartbeat quotes the last line of the build log file. Once ship's summary table exists, that line is an unfilled template row."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000825 - The watcher heartbeat shows the last event, not the last line

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

From 08:34 to 09:19 on 2026-12-05, every heartbeat for step 13 quoted `| Phases skipped | {{list or "none"}} |`. That row is an unfilled line in the summary table at the end of the build log. The step's real last event was `Lint: living-docs` at 08:45.

The heartbeat reads the last line of the file. The build log template puts a summary table after the event list, so the last line is a template row for most of the run. The coordinator cannot see the step's progress from the heartbeat.

## Wanted outcome

- The heartbeat quotes the last event line, which is the last line that starts with `- ` above the summary section.
- The age in the heartbeat comes from that event's timestamp or the file's change time, whichever is later.

## Tests

- A suite feeds the watcher a build log with a filled event list and an unfilled summary table. It checks that the heartbeat quotes the last event.
- A suite checks a build log with no summary table still works.

## Why Deferred

The coordinator found it while steps ran. The watcher belongs to the driver lane.
