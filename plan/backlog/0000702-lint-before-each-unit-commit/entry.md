---
title: "Backlog Entry: 0000702 - Run the linters before each P2 unit commit"
summary: "The implement skill runs lint only at the end of P2, so a lint finding reaches a commit and needs a fix commit."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000702 - Run the linters before each P2 unit commit

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-11-29

---

## Problem

The `ravintio-implement` skill names the affected tests for each cycle and the full suite once. It never names the linters of the stack. In claude-code-launcher, step 1 of initiative 0000041 committed code before `golangci-lint` ran. The linter then found two issues in `src/projects/trust.go` and `src/projects/trust_test.go`. The fix needed its own commit `d4103ea`. Step 5 of the same initiative hit the same gap with QF1002 in `CloseAll`.

Source: claude-code-launcher backlog entry 0000056.

## Suggested Action

Add the repo's lint and format commands from the stack declaration to the per-cycle checks of `ravintio-implement`. Run them before the commit of each unit. Acceptance: a unit commit in a Go repo follows a clean `golangci-lint run` in the build log.

## Why Deferred

The change edits a pack skill. A claude-code-launcher step must not edit pack files, so the work belongs in Zero.
