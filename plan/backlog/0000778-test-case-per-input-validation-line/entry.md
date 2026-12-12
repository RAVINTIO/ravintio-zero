---
title: "Backlog Entry: 0000778 - Test each input validation line"
summary: "A requirement rule in the Input Validation list reached green code with no test case."
status: "open"
priority: "medium"
theme: "test-discipline"
---
# Backlog Entry: 0000778 - Test each input validation line

**Source feature:** 0000739-status-warns-uncommitted-entries

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

A requirement lists rules under `## Input Validation`, outside its acceptance criteria. `ravintio-zero/skills/ravintio-test-writer/SKILL.md` asks for no case for those lines. In step 6, the logging rule had no case, and the first green code broke it. The record is `plan/postmortems/2026-12-05-blocked-line-printed-absolute-paths.md`.

## Suggested Action

Require a test case for each `Input Validation` line, or a note that no case can observe it.

## Why Deferred

The rule changes the test writer skill, which is outside the scope of step 6.
