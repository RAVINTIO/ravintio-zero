---
title: "Backlog Entry: 0000757 - Check a new permission against hook block messages"
summary: "A rule that permits a route should list what each hook message suggests, before P2 writes the rule."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000757 - Check a new permission against hook block messages

**Source feature:** 0000736-never-reword-past-a-guard

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

Step 3 of initiative 0000733 wrote a rule that permits a route that a block message names. The `gate-write` message tells the reader to add the path to `design.md`. The first rule text therefore let a step widen its own scope. The P3 security review found it.

## Suggested Action

Add a rule to the plan skill. If a requirement permits an action by reference to other text, the plan reads that text. It writes one acceptance criterion for each action the permission must exclude.

## Why Deferred

The fix changes the plan skill, outside the scope of the hook block rule.
