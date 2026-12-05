---
title: "Backlog Entry: 0000759 - The rename suite reads clones in the step temp folder"
summary: "A full local run in a step worktree fails test-0000031 when another suite holds a repo clone under .t."
status: "open"
priority: "medium"
theme: "tests"
---
# Backlog Entry: 0000759 - The rename suite reads clones in the step temp folder

**Source feature:** 0000734-eval-scores-own-run

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The driver puts the step temp folder at `{worktree}/.t`, inside the repo. `ravintio-zero/tests/test-0000031-req-001-rename.sh` searches the whole repo for the old pack name. It does not exclude `.t/`. If a clone of the repo sits there, the suite counts the clone's records as live references.

A full run on the step 1 branch failed this suite with 171 hits. The suite passed alone. It failed again with the same count when a clone sat under `.t/`. The baseline run passed, because it ran in a clean clone.

## Suggested Action

Exclude `.t/` from the search, or search only the files that git tracks. Add a case with a clone under `.t/`.

## Why Deferred

The suite and the driver temp folder are outside step 1.
