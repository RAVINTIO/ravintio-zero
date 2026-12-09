---
title: "Backlog Entry: 0000714 - P0 start writes the sentinel before any other plan file"
summary: "The gate-write hook blocks a plan write until the sentinel exists. P0 start lists the sentinel after the build log."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000714 - P0 start writes the sentinel before any other plan file

**Source feature:** claude-code-launcher 0000078-tui-project-actions

**Source phase:** P0

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-30

---

## Problem

This entry comes from claude-code-launcher entry 0000083. Paths under `plan/` below are paths in that repo.

Discovery Start Actions in `.claude/skills/ravintio-orchestrator/references/orchestrator-p0-start-actions.md` writes the sentinel at step 4 and the build log at step 5. A step that writes both in one command hits the gate-write hook, which blocks the whole command because the sentinel does not exist yet. Step 2 of initiative 0000076 lost one command to it. The retrospective is `plan/retrospectives/0000078-tui-project-actions-2026-11-30.md`.

## Suggested Action

1. Say in step 4 that the sentinel, `plan/.feature-id`, `plan/.run-mode`, and `plan/.run-speed` each need their own write, before any file under `plan/current/`.
2. Say that a step uses the Write tool for them, because a compound shell command fails as a whole.

## New evidence

On 2026-12-05, step 11 of initiative 0000733 logged a correction at 08:56. P0 had logged the run mode and run speed but wrote neither `plan/.run-mode` nor `plan/.run-speed`. Resume detection found the gap, and the step wrote both files. The order rule in this entry would close that gap too.

## Why Deferred

The loss is one command. A change to the orchestrator reference needs its own step.
