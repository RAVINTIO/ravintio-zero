---
title: "Backlog Entry: 0000854 - Driver reads a timed Resolved line"
summary: "The driver clears a stop only for a bare Resolved line, so a Resolved line with a time and a prefix leaves the step stopped."
status: "open"
priority: "high"
theme: "initiative-driver"
---
# Backlog Entry: 0000854 - Driver reads a timed Resolved line

**Source feature:** 0000100-copy-and-paste-in-the-tui (claude-code-launcher initiative 0000096)

**Source phase:** I-C Run

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-07

---

## Problem

`blockIn` in `scripts/initiative-run.mjs` accepts a `Blocked:` or `Question:` line with an `hh:mm` time and a short prefix. It clears the block only on a line that starts with `Resolved:`. The reply convention writes `18:41 P0 Discovery: Resolved: ...`, so the driver misses it.

In claude-code-launcher initiative 0000096, step 2 ran from P0 to P4 and wrote its ready file. The driver then stopped on the old 14:01 `Blocked:` line, and the queue never took PR #78. The coordinator added a bare `Resolved:` line to clear it.

## Suggested Action

Match `Resolved:` with the same optional list marker, time, and prefix that `BLOCK_LINE` allows. Apply the same pattern in the status script and the watcher.

The check: a test log with `14:01 P0 Discovery: Blocked: x` and then `18:41 P0 Discovery: Resolved: y` returns no open block.

## Why Deferred

Found during a claude-code-launcher initiative run. The fix belongs in the pack.
