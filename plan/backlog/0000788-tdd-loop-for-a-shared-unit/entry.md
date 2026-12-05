---
title: "Backlog Entry: 0000788 - Name the TDD loop for one unit with several requirements"
summary: "The implement skill runs its loop per requirement, but a plan can hold several requirements in one unit with one script."
status: "open"
priority: "low"
theme: "implement"
---
# Backlog Entry: 0000788 - Name the TDD loop for one unit with several requirements

**Source feature:** 0000746-build-log-check-fixes

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The `## TDD inner loop` section of `ravintio-zero/skills/ravintio-implement/SKILL.md` runs three subagents for each requirement. The plan rules can place several requirements in one unit when they write one file. No rule says how the loop runs then. Step 13 of initiative 0000733 ran three test writers in one batch, then one implementer, and logged a departure. The `Improve:` markers name a requirement, while one review covers the whole unit.

Source retrospective: `plan/retrospectives/0000746-build-log-check-fixes-2026-12-05.md`.

## Suggested Action

State in the implement skill how the loop and its markers run for a unit that holds several requirements. A suite pins the rule.

## Why Deferred

The rule changes the loop text, which is outside the three build log check fixes.
