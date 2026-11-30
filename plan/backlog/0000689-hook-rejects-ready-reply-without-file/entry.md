---
title: "Backlog Entry: 0000689 - A hook rejects a Ready reply with no ready file"
summary: "A step session can still reply Ready with no ready file, because no hook checks the file before the reply."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000689 - A hook rejects a Ready reply with no ready file

**Source feature:** 0000657-retrospective-in-every-step

**Source phase:** P0

**Deferral source:** deliberate scope decision

**Date filed:** 2026-11-30

---

## Problem

Entry 0000686 asked for a hook or a final check that rejects a `Ready:` reply when the step's `ready` file does not exist. Step 35 of initiative 0000613 makes `initiative-ready.mjs` read the file back and tells ship to stop with `Blocked:` on a failed read-back. A session that skips the helper can still reply `I-D Advance: Ready:` with no file.

## Suggested Action

Extend the reply writing hook. When a step session replies `I-D Advance: Ready:`, run `initiative-ready.mjs --check` and reject the reply if it exits 1.

## Why Deferred

The hook change lies outside the ship lane of step 35. It needs its own design and tests for the reply writing hook.
