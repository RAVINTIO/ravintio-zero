---
title: "Backlog Entry: 0000723 - A live-run stop names the output to inspect"
summary: "A human stop for a live run passed on an exit code while the run built nothing, because the stop line asked for no look at its output."
status: "open"
priority: "medium"
theme: "validation"
---
# Backlog Entry: 0000723 - A live-run stop names the output to inspect

**Source feature:** 0000643-langfuse-skill-evaluation

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-04

---

## Problem

The P3 stop of step 30 passed a live evaluation on `exit 0`. Both live runs built nothing, and nobody read what the runs produced until the second one passed. The source record is `plan/retrospectives/0000643-langfuse-skill-evaluation-2026-12-04.md`.

## Suggested Action

Ask `ravintio-validate-and-accept` to name, in each live-run stop, one output of the work under test that proves the run did that work. P3 reads that output before it logs the stop as passed.

## Why Deferred

The change edits a phase skill, which is outside the scope of step 30.
