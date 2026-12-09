---
title: "Backlog Entry: 0000810 - id-collisions.mjs has no command line"
summary: "The initiative chart tells a step to run id-collisions.mjs after a base merge, but the file exports a function and prints nothing."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000810 - id-collisions.mjs has no command line

**Source feature:** 0000750-ship-fails-weakened-manifest

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

Source retrospective: `plan/retrospectives/0000750-ship-fails-weakened-manifest-2026-12-06.md`

---

## Problem

The chart decision for a base merge says to run `node ravintio-zero/scripts/id-collisions.mjs`. The file only exports `renumberCollisions`. Run as a command, it exits 0 and changes nothing, so a step reads silence as "no collision". In step 17, the merge brought ADR 0389 and four backlog ids that the step also held. The command printed nothing. The function, run by hand, failed when the agent had already renamed the ADR.

## Wanted outcome

- `id-collisions.mjs` runs as a command, prints one line for each renumber, and exits 0.
- It also names a collision that it cannot fix and exits 1.
- The function skips a file that the agent already renamed, instead of failing.

## Tests

- A suite runs the command in a repo with one ADR collision and one backlog collision, and checks the printed lines.
- A suite renames the ADR by hand first and checks that the command still finishes.

## Why Deferred

The step fixed its own collisions by hand. The change touches the merge flow, which is outside step 17.
