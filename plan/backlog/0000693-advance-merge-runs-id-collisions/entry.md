---
title: "Backlog Entry: 0000693 - I-D Advance runs id-collisions after the base merge"
summary: "A step that merges the initiative branch renumbers colliding ids by hand, because the I-D Advance merge text names only shared-files.mjs."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000693 - I-D Advance runs id-collisions after the base merge

**Source feature:** 0000657-retrospective-in-every-step

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-30

---

## Problem

Step 35 merged the initiative branch twice before its PR checked clean. Each merge brought an ADR number and two backlog ids that another step had taken. The step found the duplicates through the `backlog-index.mjs --check` CI job and renumbered by hand, which cost two pushes and about five minutes.

`ravintio-zero/scripts/id-collisions.mjs` already finds and fixes these. Rule `rm-advance-mergeable` in `ravintio-zero/standards/roadmap-standards.md` names `shared-files.mjs` only.

## Suggested Action

Name `id-collisions.mjs` in rule `rm-advance-mergeable` and in the ship skill, so a step runs it after each base merge and before the push. Pin the text in a suite.

## Why Deferred

The change edits I-D Advance text outside the scope of step 35. Retrospective: `plan/retrospectives/0000657-retrospective-in-every-step-2026-11-30.md`.
