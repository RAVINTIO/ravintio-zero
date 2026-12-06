---
title: "Backlog Entry: 0000818 - Proposals cite the archived chart"
summary: "A migration proposal that a step writes cites plan/current-initiative/initiative.md, and the link goes stale at delivery."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000818 - Proposals cite the archived chart

**Source feature:** claude-code-launcher initiative 0000089

**Source phase:** I-E Delivery

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

Step 1 of claude-code-launcher initiative 0000089 wrote `src/projects/docs/migrations/proposed-projects-root-setting.md`. Line 18 cites the `## Schema changes` row in `plan/current-initiative/initiative.md`. Delivery moves that folder to `plan/_archive/`, so the link then names the next initiative's chart. Step 4 of the same initiative fixed one such link from initiative 0000063. At delivery, `gate-write` blocks the coordinator from fixing a link under `src/`, so the stale link stays.

## Suggested Action

The migration proposal template tells a step to cite the chart by its archive path, `plan/_archive/0000818-{slug}-initiative-{date}/initiative.md`. A check fails a step PR that adds `plan/current-initiative` to a file under `src/`. A test covers both.

## Why Deferred

The fix changes a pack template and a pack check, which a claude-code-launcher step must not edit.
