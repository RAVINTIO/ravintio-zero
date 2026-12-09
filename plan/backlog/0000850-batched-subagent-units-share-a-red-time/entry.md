---
title: "Backlog Entry: 0000850 - Batched subagent units share a RED time"
summary: "The implement skill logs one RED time for each unit, but a parallel batch of subagent units gets one time from the dispatcher."
status: "open"
priority: "medium"
theme: "implement"
---
# Backlog Entry: 0000850 - Batched subagent units share a RED time

**Source feature:** 0000753-trace-process-reference

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

The plan placed three units in one batch. The dispatcher marked RED for the three units in one call, so check 11 of `build-log-check.mjs` reported one shared time. The plan rule `plan-inline-batch-one-unit` covers inline units only. The step merged the units in the log and wrote a `Rework:` line.

## Suggested Action

Extend the implement skill so a parallel batch of subagent units logs the RED line of each unit at its own dispatch time. Or let the plan skill name a batch as one logged unit.

## Why Deferred

The step builds a trace. It does not change the implement or plan skills.
