---
title: "Backlog Entry: 0000698 - Plan scan cause for a new top-level pack folder"
summary: "The plan scan misses that a new top-level pack folder needs a README table row and a design path."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000698 - Plan scan cause for a new top-level pack folder

**Source feature:** 0000642-skill-evaluation-suite

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-30

---

## Problem

Step 29 planned a new `ravintio-zero/evals/` folder. The full suite then failed `test-0000019-req-005-self-description-check.sh` and `test-0000042-req-009-pack-identifiers.sh`, because the README table has a row for each top-level pack folder. The README edit also needed a path in `## Component Paths`, and `gate-write` cannot list a bare root file. The step moved the briefs under `scripts/` and lost about 35 minutes to a second full run.

## Suggested Action

Add a cause to `test-impact-causes.md`. If the run adds a top-level folder under `ravintio-zero/`, list the self-description check, the README row, and the `README.md` path for the design.

## Why Deferred

The fix changes the plan skill and its cause list. It needs its own step.
