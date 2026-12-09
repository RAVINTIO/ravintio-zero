---
title: "Backlog Entry: 0000832 - Commit guidance names literal paths for git add"
summary: "block-forced-add refused a variable path in git add for steps 4 and 17. Each step lost one command."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000832 - Commit guidance names literal paths for git add

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** P3 and P4

**Deferral source:** coordinator finding on 2026-12-06, initiative 0000733

---

## Problem

On 2026-12-06, `block-forced-add` refused a `git add` that held a variable path, at 02:34 in step 4 and at 03:38 in step 17. Both steps read `hook-enforcement.md` and reran the call with literal paths. The commit standards do not say that the hook needs literal paths.

## Wanted outcome

- `commit-standards.md` and the ship skill say that every `git add` path is literal.
- The hook message names the literal-path rule.

## Tests

- A suite checks that the commit standards name the literal-path rule.

## Why Deferred

The block cost one command per step. The guard stays as it is.
