---
title: "Backlog Entry: 0000784 - A plan scan cause for living doc edits"
summary: "The Test impact scan has no cause for a living doc edit, so a plan misses the suites that check the shape of that doc."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000784 - A plan scan cause for living doc edits

**Source feature:** 0000742-plan-batch-guard-pin-rules

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The plan listed a living docs unit that edits `docs/how-zero-works.md`. Its Test impact table listed no suite for that unit. `test-0000646-req-001-how-zero-works.sh` allows one sentence for each numbered step. The unit added a second sentence, and the suite failed in P2. The causes in `ravintio-plan/references/test-impact-causes.md` cover no living doc edit.

## Suggested Action

Add a `Living doc edit` cause. For each file under `docs/` that a unit edits, grep `ravintio-zero/tests/` for the file name, and list each match under `## Test impact`.

## Why Deferred

The cause needs a higher scan line cap in the cap suites. That change is outside the three backlog entries of this step.
