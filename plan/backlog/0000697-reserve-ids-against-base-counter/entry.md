---
title: "Backlog Entry: 0000697 - Reserve ids against the base counter"
summary: "A step reserves an ADR id and a backlog id from its own branch counter, so parallel steps collide at the base merge."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000697 - Reserve ids against the base counter

**Source feature:** 0000641-local-web-console

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-30

**Source retrospective:** `plan/retrospectives/0000641-local-web-console-2026-11-30.md`

---

## Problem

Parallel steps reserve ids from the counter on their own branch. Step 28 reserved ADR 0372 and backlog id 0000695. Another step took both ids first. The base merge then showed a conflict in `docs/decisions-index.md`, and CI failed on `Check the backlog index` with a duplicate backlog id. The step renumbered by hand and lost one CI run of about 7 minutes.

## Suggested Action

Make `reserve-id.mjs` read the counter from the tip of the initiative branch on `origin` and take the higher value. A step then reserves a free id even when a sibling step merged first.

## Why Deferred

The change touches the shared id script that every step uses. It needs its own plan and tests.
