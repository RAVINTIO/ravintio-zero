---
title: "Backlog Entry: 0000873 - Small code units need an inline path"
summary: "ravintio-implement requires TDD subagents for each code unit, and small initiative steps run their code units without them."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000873 - Small code units need an inline path

**Source feature:** 0000122-project-groups (repo claude-code-launcher)

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-10

---

## Problem

`ravintio-implement` allows an inline unit only for class `content`. Each code unit must run the test-writer, implementer, and refactor subagents, plus the improvement loop. A step of three small Go units ran them in the step session instead, and the build log records that departure. No check fails when a run does this.

## Suggested Action

State when a code unit may run inline, such as below a size limit. Otherwise add a check that fails a code unit with no subagent dispatch.

## Why Deferred

The change is in the pack, and the active feature is in another repo.
