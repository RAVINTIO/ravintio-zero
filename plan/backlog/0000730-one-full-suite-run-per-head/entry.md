---
title: "Backlog Entry: 0000730 - Reuse one full suite run for P2 and P3"
summary: "A step runs the full suite three times locally, and each run takes about 30 minutes."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000730 - Reuse one full suite run for P2 and P3

**Source feature:** 0000646-how-zero-works

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-04

Source retrospective: `plan/retrospectives/0000646-how-zero-works-2026-12-04.md`.

---

## Problem

Step 32 ran the full suite for the baseline, at P2, and at P3. The build log of the step records all three.

## Suggested Action

Let P3 reuse the P2 run when the head tree has not moved.

## Why Deferred

Step 32 adds a doc and its test. This change edits the ship skill or the validate skill.
