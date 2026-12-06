---
title: "Backlog Entry: 0000821 - Check that a UI element a design names can show"
summary: "A design can name a UI element that the named screen state hides, and the gap surfaces only in P2."
status: "open"
priority: "low"
theme: "plan-checks"
---
# Backlog Entry: 0000821 - Check that a UI element a design names can show

**Source feature:** 0000090-project-names-from-path, in the repo `claude-code-launcher`

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

A confirmed design said that a terminal screen shows an error on its status line while a text prompt is open. The view code draws the prompt in place of the status line. No P0 or P1 step reads the view code for a message that a requirement names. The P2 test failed, and the run changed a file that neither the plan nor the implementer brief listed.

## Suggested Action

In the plan phase, if a requirement names a UI message, read the code that draws it in that state. List that file in the branch-point reads table of the execution plan.

## Why Deferred

The fix belongs to the pack, and the source run changes another repo.
