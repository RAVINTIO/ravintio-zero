---
title: "Backlog Entry: 0000779 - Scratch fixtures in dispatched units trip block-forced-add"
summary: "Four dispatched units in one step built scratch repos with a variable in git add, and the guard blocked each one."
status: "open"
priority: "medium"
theme: "guards"
---
# Backlog Entry: 0000779 - Scratch fixtures in dispatched units trip block-forced-add

**Source feature:** 0000739-status-warns-uncommitted-entries

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

**Source retrospective:** `plan/retrospectives/0000739-status-warns-uncommitted-entries-2026-12-05.md`

---

## Problem

Four dispatched units of step 6 had a command blocked by `block-forced-add`. Each command held a shell variable in a `git add`, three of them in scratch repos for probes. Two units then ran no probe at all. A line in the dispatch prompt about literal paths did not prevent the fourth block.

## Suggested Action

Give units a supported way to build a scratch repo, such as a fixture helper in `ravintio-zero/tests/helpers/`. Name it in the dispatch template of `agent-dispatch-standards.md`. The guard itself stays as it is.

## Why Deferred

It changes the dispatch standard and the test helpers, which are outside the scope of step 6.
