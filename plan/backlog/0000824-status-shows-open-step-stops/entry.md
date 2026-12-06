---
title: "Backlog Entry: 0000824 - The status script shows a step's open stop"
summary: "initiative-status.mjs printed no live stops and listed step 4 as running while its build log held an open Blocked line."
status: "open"
priority: "high"
theme: "initiative"
---
# Backlog Entry: 0000824 - The status script shows a step's open stop

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

At 10:12 on 2026-12-05, step 4 logged `Blocked:` on a PR conflict. From 10:19 to 11:21, `initiative-status.mjs` printed `no live stops` and `running step 4`. The coordinator learned of the stop only from the watcher.

## Wanted outcome

- The status script reads each running step's build log and prints its open `Blocked:` line with no later `Resolved:` line.
- It prints `stopped step {n}` and not `running step {n}` for that step.

## Tests

- A suite feeds the status script a running step with an open `Blocked:` line and checks the output.
- A suite checks that a later `Resolved:` line clears it.

## Why Deferred

The coordinator found it during the step 4 stop. The driver lane owns the status script.
