---
title: "Backlog Entry: 0000670 - Conflict guidance says to regenerate the backlog index"
summary: "The standards do not say how to fix a merge conflict in plan/backlog/index.md, so a hand edit left the index stale."
status: "open"
priority: "medium"
theme: "initiative-driver"
---
# Backlog Entry: 0000670 - Conflict guidance says to regenerate the backlog index

**Source feature:** 0000615-queue-refuses-unarchived-plan

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

Step 2 merged the initiative branch into PR #270 and hit a conflict in `plan/backlog/index.md`. The agent hand-edited the generated file. The result was stale, and `validate-branch` and one shard 3 suite failed. See `plan/postmortems/2026-11-29-pr-270-known-file-list-and-stale-index.md`.

## Suggested Action

Add a rule to `ravintio-zero/standards/roadmap-standards.md`. On a conflict in `plan/backlog/index.md`, take either side and run `node ravintio-zero/scripts/backlog-index.mjs`. Add a test for it.

## Why Deferred

The step's scope is the queue check. The rule needs its own design decision.
