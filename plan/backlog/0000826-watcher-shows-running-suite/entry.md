---
title: "Backlog Entry: 0000826 - The watcher heartbeat says when a step runs its full suite"
summary: "A step running the full suite in a clean clone writes nothing for up to an hour. The heartbeat cannot tell that from a step that has stopped responding."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000826 - The watcher heartbeat says when a step runs its full suite

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

Between 08:49 and 09:19 on 2026-12-05, the build logs of steps 4, 12, and 13 stayed unchanged for 20 to 46 minutes. Each step was running the full suite in a clean clone under its `.t/` folder. The coordinator had to run `ps` to learn that.

The heartbeat gives only the last line and its age. A long quiet spell looks the same whether a suite runs or the step has stopped responding.

## Wanted outcome

- The heartbeat adds `suite running` when a process runs under the step's `.t/ravintio-clean-clone-*` folder.
- The heartbeat names the current suite and how long the clean-clone run has lasted.
- The skill's stale rule says that a quiet log during a suite run is not stale.

## Tests

- A suite checks the heartbeat text with and without a clean-clone process.
- A suite checks that the skill names the suite-running case in its stale rule.

## Why Deferred

The coordinator found it while steps ran. The watcher belongs to the driver lane.
