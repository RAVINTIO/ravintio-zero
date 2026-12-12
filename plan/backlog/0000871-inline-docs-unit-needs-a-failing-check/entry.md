---
title: "Backlog Entry: 0000871 - Inline docs unit needs a failing check"
summary: "The build log check demands RED and GREEN lines for an inline documentation unit, and the implement skill names no failing check for one."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000871 - Inline docs unit needs a failing check

**Source feature:** 0000123-coverage-gate-refuses-a-terminal (repo `claude-code-launcher`)

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-10

---

## Problem

`ravintio-zero/scripts/build-log-check.mjs` check 7 demands `RED:` and `GREEN:` lines for each `Done:` line with tier `inline`. The `ravintio-implement` skill tells an inline unit to write a failing test. It names no check for a unit that edits only documentation. In run 0000123, the living docs unit ran with no failing check. The log check then failed at ship, after CI had passed.

## Suggested Action

Either name the failing check for a documentation unit in `ravintio-implement`, or exempt a unit that writes only documentation in check 7.

## Why Deferred

The run was a step of initiative 0000114 in another repo, and the gap belongs to the pack.
