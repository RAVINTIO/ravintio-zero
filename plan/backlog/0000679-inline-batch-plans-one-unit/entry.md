---
title: "Backlog Entry: 0000679 - Inline batch plans one unit"
summary: "A plan that builds several units in one inline batch gets RED lines with one shared time, and ship blocks."
status: "open"
priority: "medium"
theme: "build-log"
---
# Backlog Entry: 0000679 - Inline batch plans one unit

> Path: `plan/backlog/0000679-inline-batch-plans-one-unit/entry.md`.

**Source feature:** 0000625-clean-clone-suite-gaps

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

Steps 2 and 12 planned three units that the agent built in one inline batch. Their `RED:` lines share one time. Check 11 of `ravintio-zero/scripts/build-log-check.mjs` blocked P4 at ship, and a queue item had to merge the units by hand.

## Suggested Action

Add a rule to the plan skill. If units share a batch and run inline, the plan lists them as one unit. The plan check can also warn when two inline units share a batch and a file kind.

## Why Deferred

The change edits the plan skill and needs its own design decision. It is not part of the clean-clone suite fixes.
