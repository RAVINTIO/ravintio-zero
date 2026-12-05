---
title: "Backlog Entry: 0000781 - Plan turns each Test impact row into a unit or a checklist line"
summary: "A plan can list a file under Test impact and give the edit to no unit."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000781 - Plan turns each Test impact row into a unit or a checklist line

**Source feature:** 0000743-implement-preflight-and-linters

**Source phase:** P0

**Deferral source:** deliberate scope decision

**Date filed:** 2026-12-05

---

## Problem

Step 8 of initiative 0000613 listed `run-tests.sh` under the New test file cause. The plan gave the edit to no unit, so CI failed. This was the optional action of entry 0000667.

## Suggested Action

Make the `ravintio-plan` skill turn each Test impact row that needs an edit into a unit or a checklist line.

## Why Deferred

The scope of feature 0000743 lists it as deferred. Step 9 of initiative 0000733 owns the plan rules. The P2 pre-flight rule now catches the failure before CI.
