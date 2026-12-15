---
title: "Backlog Entry: 0000915 - The baseline rule and the implement rule disagree on an end marker"
summary: "The baseline rule asks for `; echo done` after the suite command, and the implement rule asks for no command after it, so a suite output can fail the reuse check."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000915 - The baseline rule and the implement rule disagree on an end marker

**Source feature:** 0000889-plan-rules-for-inputs-and-permissions

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-15

---

## Problem

Rule `p0-start-baseline` tells the agent to end the suite command with `; echo done`. Rule `implement-full-suite-once` says to add no command after the clone command, because `suite-reuse.mjs` needs the exit line last. The agent followed the first rule for the P2 run. `suite-reuse.mjs check` then printed `the output does not end with the exit line` and exited 1. P3 ran the full suite again, which took about 33 minutes. Source retrospective: `plan/retrospectives/0000889-plan-rules-for-inputs-and-permissions-2026-12-15.md`.

## Suggested Action

Make both rules give one way to wait for the run. A wait on the task process id needs no marker. If a marker stays, `suite-reuse.mjs` could skip one trailing marker line.

## Why Deferred

The change edits the orchestrator and implement skills, which is outside the scope of step 13.
