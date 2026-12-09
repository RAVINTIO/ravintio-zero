---
title: "Backlog Entry: 0000872 - Shared files misses common step conflicts"
summary: "Two concurrent steps conflict on living doc and component manifest header lines, and the step stops for a human."
status: "open"
priority: "high"
theme: "initiative"
---
# Backlog Entry: 0000872 - Shared files misses common step conflicts

**Source feature:** 0000119-project-rows-show-the-git-branch (claude-code-launcher)

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-10

---

## Problem

`ravintio-zero/scripts/shared-files.mjs` resolves conflicts only on the counters, the backlog index, `docs/decisions-index.md`, and `docs/architecture-overview.md`. A step also edits these on every run:

- The `Last updated:` line of `docs/component-registry.md` and `docs/dependency-graph.md`
- The `feature`, `version`, and `updatedAt` lines of `src/*/component.yml`

In claude-code-launcher, initiative 0000114, step 5 merged while step 1 ran. PR #92 then conflicted on three of those files, and step 1 stopped. Every hunk held a header line only.

## Suggested Action

Add the two living docs to the `LIVING_DOCS` list. Resolve the manifest header lines by keeping the higher version and the PR branch's `feature` line.

## Why Deferred

The fault sits in the pack, and the step that found it belongs to another repo.
