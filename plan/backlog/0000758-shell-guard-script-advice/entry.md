---
title: "Backlog Entry: 0000758 - The shell guard advice can read as a way round a guard"
summary: "A roadmap standards rule tells the coordinator to move a guarded command form into a script."
status: "open"
priority: "medium"
theme: "guards"
---
# Backlog Entry: 0000758 - The shell guard advice can read as a way round a guard

**Source feature:** 0000736-never-reword-past-a-guard

**Source phase:** P0

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

Rule `rm-shell-guards` in `ravintio-zero/standards/roadmap-standards.md` says that `merge-guard` and `block-forced-add` block variables, compound commands, and quoted flags. It ends with "Put such a command in a script instead". The guards do not read what a script runs.

Feature 0000736 says a step never rewords, splits, encodes, or reorders a command to get past a hook block. The two rules can read as a conflict. An agent could treat the script advice as a way round a fail-closed guard.

## Suggested Action

Narrow the advice. It should say that a script never runs an action that a guard blocks. It should name the repeated tasks that a script may hold.

## Why Deferred

Entry 0000719 covers the orchestrator, the implement skill, and `hook-enforcement.md`. This rule belongs to coordinator shell tasks and needs its own decision.
