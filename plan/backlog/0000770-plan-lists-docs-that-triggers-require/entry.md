---
title: "Backlog Entry: 0000770 - Plan lists the docs that a doc manifest requires"
summary: "The plan misses a living doc that an update_when glob triggers, so the ship docs check finds it after validation."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000770 - Plan lists the docs that a doc manifest requires

**Source feature:** 0000741-new-plan-scan-causes

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

Step 8 edited a plan skill reference. The plan listed `docs/architecture-overview.md` as its only living doc. At ship, `docs-check.mjs ship` also required `docs/how-zero-works.md`, because its manifest lists `ravintio-plan/**` under `update_when`. The step then edited that doc after validation. Source retrospective: `plan/retrospectives/0000741-new-plan-scan-causes-2026-12-05.md`.

## Suggested Action

Make the plan skill match the files of each unit against the `update_when` globs in `docs/manifest/`. List each triggered doc in the living docs unit.

## Why Deferred

The change edits the plan skill and needs its own step.
