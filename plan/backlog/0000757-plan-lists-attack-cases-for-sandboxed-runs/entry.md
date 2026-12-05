---
title: "Backlog Entry: 0000757 - A plan lists the attack cases of a less trusted process"
summary: "The plan phase asks for no abuse cases when a script runs a process that it must contain, so P3 review finds them late."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000757 - A plan lists the attack cases of a less trusted process

**Source feature:** 0000734-eval-scores-own-run

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

Step 1 of initiative 0000733 asked the eval runner to contain a model session. The plan listed no abuse case for that session. The P3 security review then found an inherited `GIT_DIR` that reached the source repo. It also found output links that the runner followed. The step reworked all three requirements.

## Suggested Action

Add a rule to the plan skill. When a unit contains or sandboxes another process, the plan lists what that process can leave behind and what the parent hands it. Each case gets an acceptance criterion. Entry 0000701 covers the same idea for guard changes.

## Why Deferred

The plan skill is outside step 1.
