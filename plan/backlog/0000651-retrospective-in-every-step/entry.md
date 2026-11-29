---
title: "Backlog Entry: 0000651 - Ship writes a retrospective in every step"
summary: "Step 6 of a consumer initiative shipped with Retrospective: none, because ship lets a step skip the record."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000651 - Ship writes a retrospective in every step

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-11-28

---

## Problem

Ship runs `ravintio-retrospective` last. It accepts `Retrospective: none` when the skill writes no record, and a missing retrospective never blocks ship (rule `rm-ship-retro` in `ravintio-zero/skills/ravintio-ship/SKILL.md`).

In the consumer `claude-code-launcher`, step 6 of initiative 0000041 (`0000054-launcher-cleanup`) shipped with `Retrospective: none` in its build report. The initiative retrospective then had no step record to draw on for that step. Step 5 (`0000053-remove-hub`) has no retrospective either, because its ship never finished.

## Suggested Action

- Ship always writes a retrospective for a step run, even a short one.
- `Retrospective: none` stays valid only outside an initiative, or it needs a stated reason.
- A check at delivery lists each step with no retrospective.

## Why Deferred

Found in a consumer repo during an initiative run. The fix belongs to the pack, not the consumer.
