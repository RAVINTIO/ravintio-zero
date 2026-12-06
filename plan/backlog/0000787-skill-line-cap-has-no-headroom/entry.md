---
title: "Backlog Entry: 0000787 - The skill line cap has no headroom for parallel steps"
summary: "All skill files hold 1720 of 1720 lines, so the next added line fails the cap suites."
status: "open"
priority: "high"
theme: "pipeline"
---
# Backlog Entry: 0000787 - The skill line cap has no headroom for parallel steps

**Source feature:** 0000743-implement-preflight-and-linters

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

Two parallel steps passed the 1720 line cap together, and neither passed it alone. The step found it only at a base merge, and joined one anchor line to its bullet. All skill files now hold exactly 1720 lines. The source retrospective is `plan/retrospectives/0000743-implement-preflight-and-linters-2026-12-05.md`.

## Suggested Action

Move rules from the largest skills to `references/` files to free lines. Make the plan skill record the free lines under the cap when a unit edits a skill.

## Why Deferred

It changes several skills, which is outside the scope of the step.
