---
title: "Backlog Entry: 0000814 - Run the docs edit pass before the P2 full suite"
summary: "The P3 docs edit pass moves two doc lines after the P2 suite run, so the reuse check refuses the run and P3 cannot reuse it."
status: "open"
priority: "low"
theme: "implement"
---
# Backlog Entry: 0000814 - Run the docs edit pass before the P2 full suite

**Source feature:** 0000748-advance-waits-for-pipeline

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

The P2 full suite ran in a clean clone and passed. The P3 docs edit pass then changed one phrase in `docs/architecture-overview.md` and one in an ADR. `suite-reuse.mjs check` exited 1 for a moved file outside `plan/current/`. A new full run takes about 50 minutes, so the step ran 54 related suites and left the full run to CI. See the retrospective `plan/retrospectives/0000748-advance-waits-for-pipeline-2026-12-06.md`.

## Suggested Action

Give P2 a docs edit pass over its own changed docs before it starts the full suite. P3 then finds the docs already edited and reuses the run.

## Why Deferred

The change edits the implement and validate skills, which sit outside the scope of step 15.
