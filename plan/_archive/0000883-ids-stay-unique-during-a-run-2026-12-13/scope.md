---
title: "Scope - Ids stay unique during a run"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Ids stay unique during a run

**Skill:** [plan](../../ravintio-zero/skills/ravintio-plan/SKILL.md)
**Feature:** 0000883-ids-stay-unique-during-a-run
**Version:** 0.213.0

## In Scope

- `reserve-id.mjs` reads the counters of the other worktrees and requires an origin URL.
- A new `backlog-slug-check.mjs` and a line in `ravintio-file-backlog` that runs it.
- A new `initiative-branch.mjs` module that `reserve-id.mjs` and `backlog-uncommitted.mjs` import.
- `backlog-uncommitted.mjs` rereads files, lists rewrites, names the ids of a failed run, ignores a local upload-pack setting, and strips Unicode format characters.
- `id-collisions.mjs`, `pipeline-wait.mjs`, `initiative-activate.mjs`, and `initiative-queue.mjs` take the hardening of 0000811.
- Each script change lands in both `src/ravintio-zero/` and `ravintio-zero/`, with a test in both trees.

## Out of Scope

- Findings S-007 to S-009 of 0000739.
- The rewrite limit of 0000811 to `docs/adr/` and `plan/backlog/`. The rewrite limit covers Markdown files, because the index and note links need it.
- Any change that lets a guard pass more input.

## Deferred

Nothing deferred.
