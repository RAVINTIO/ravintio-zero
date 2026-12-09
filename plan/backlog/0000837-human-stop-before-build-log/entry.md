---
title: "Backlog Entry: 0000837 - A human stop before the build log reaches the driver"
summary: "Step 19 asked its planned human-stop question before it wrote a build log. The driver and watcher saw no stop for 76 minutes."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000837 - A human stop before the build log reaches the driver

**Source feature:** 0000752-codex-real-run

**Source phase:** P0

**Deferral source:** coordinator finding on 2026-12-06, initiative 0000733

---

## Problem

At 05:28 on 2026-12-06, step 19 ended its turn on a `Question:` for its planned human stop. It had not created `plan/current/build-log.md`. The driver reads stops from the build log, so it wrote no stop record. It reported the stop only at 06:44, when no other step ran. The watcher printed `no build log yet` for the whole wait.

## Wanted outcome

- A step that stops at P0 writes the build log first, with the `Question:` line in it.
- The driver also reads a `Question:` or `Blocked:` line from the last session result and records the stop.
- The watcher relays that stop as an event.

## Tests

- A suite feeds the driver a session result that ends on a `Question:` line with no build log, and checks the stop record.

## Why Deferred

The coordinator found it during the step 19 stop.
