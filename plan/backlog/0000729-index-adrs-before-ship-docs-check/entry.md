---
title: "Backlog Entry: 0000729 - Index ADRs before the ship docs check"
summary: "The ship docs check fails on a run with an ADR, because the index update comes later."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000729 - Index ADRs before the ship docs check

**Source feature:** 0000646-how-zero-works

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-04

Source retrospective: `plan/retrospectives/0000646-how-zero-works-2026-12-04.md`.

---

## Problem

Ship Step 3 runs `docs-check.mjs ship`. Ship Step 4 adds the ADR row to `docs/decisions-index.md`. A run with a fresh ADR therefore fails the check at Step 3.

## Suggested Action

Move the ADR acceptance and the index row before the check.

## Why Deferred

Step 32 adds a doc and its test. This change edits the ship skill or the validate skill.
