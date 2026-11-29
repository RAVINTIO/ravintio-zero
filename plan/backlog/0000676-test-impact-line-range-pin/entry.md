---
title: "Backlog Entry: 0000676 - Test impact scan has no cause for a line-range pin"
summary: "A suite reads the first 200 lines of a script, so a longer header comment broke it. The plan scan never lists that kind of pin."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000676 - Test impact scan has no cause for a line-range pin

**Source feature:** 0000622-restart-refreshes-stale-worktree

**Source phase:** P3 Validate

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

`test-0000511-req-001-003-stop-summary.sh` reads `sed -n 1,200p` of `initiative-run.mjs`. A header comment that adds lines above the text it looks for breaks the suite. CI found it. The Test impact scan listed no suite for it.

## Suggested Action

Add a cause to `ravintio-plan/references/test-impact-causes.md`. For each edited script, grep the tests for a `sed -n` range on that file and list each match.

## Why Deferred

The step fixed its own failure. A new scan cause is a separate change to the plan skill.
