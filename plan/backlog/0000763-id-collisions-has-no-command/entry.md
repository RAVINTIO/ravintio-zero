---
title: "Backlog Entry: 0000763 - id-collisions.mjs has no command line"
summary: "Chart decisions tell a step to run id-collisions.mjs, but a direct run does nothing and exits 0."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000763 - id-collisions.mjs has no command line

**Source feature:** 0000738-reserve-ids-against-base

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The initiative chart of 0000733 tells a step to run `node ravintio-zero/scripts/id-collisions.mjs` after a base merge. The script exports `renumberCollisions` and reads no command line. A direct run does nothing and exits 0. A step that trusts it pushes two ADRs under one number. Step 5 called the export from `node -e`.

## Suggested Action

Add a command line that runs the renumber on the merge commit, prints each change, and stages the files.

## Why Deferred

The change edits a script that the merge queue uses, outside this run.
