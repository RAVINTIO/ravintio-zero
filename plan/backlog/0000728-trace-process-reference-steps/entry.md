---
title: "Backlog Entry: 0000728 - Trace each process reference step to a rule"
summary: "No check compares a step in docs/how-zero-works.md with the skill or standard that supports it."
status: "open"
priority: "medium"
theme: "documentation"
---
# Backlog Entry: 0000728 - Trace each process reference step to a rule

**Source feature:** 0000646-how-zero-works

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-04

---

## Problem

`test-0000646-req-001-how-zero-works.sh` checks the shape and wording of `docs/how-zero-works.md`. No check compares a step with its source. A first draft passed the suite with 8 steps that the sources did not support.

## Suggested Action

Map each step to a rule anchor in a skill or standard. A suite fails a step whose anchor is missing or whose rule text changes.

## Why Deferred

The scope of step 32 excludes new check machinery. The map needs its own design decision.
