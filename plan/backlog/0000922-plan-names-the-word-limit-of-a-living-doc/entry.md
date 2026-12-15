---
title: "Backlog Entry: 0000922 - Plan names the word limit of a living doc"
summary: "A living doc can sit at its word limit, so the plan should name the limit and plan a trim before P2 adds text."
status: "open"
priority: "low"
theme: "plan"
---
# Backlog Entry: 0000922 - Plan names the word limit of a living doc

**Source feature:** 0000890-plan-rules-for-guards-and-p3-runs

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-15

---

## Problem

`docs/architecture-overview.md` and `docs/how-zero-works.md` sat at their `limits.words` in `docs/manifest/`. Unit U2 of step 14 added text and `docs-check.mjs check` failed. The unit then cut existing text in three passes. The plan listed the triggered docs and did not name their limits. The source retrospective is `plan/retrospectives/0000890-plan-rules-for-guards-and-p3-runs-2026-12-15.md`.

## Suggested Action

Extend rule `plan-living-docs-triggers` in `ravintio-plan/references/plan-rules.md`. For each triggered doc, the plan reads `limits` in its manifest and names the words left. If the unit adds more words than that, the plan names the text to trim. A suite checks that the rule names `limits`.

## Why Deferred

The step builds other plan rules. This change edits the same rule file and needs its own suite.
