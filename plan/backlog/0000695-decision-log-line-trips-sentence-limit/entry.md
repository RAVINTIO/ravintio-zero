---
title: "Backlog Entry: 0000695 - A decision log line trips the prose sentence limit"
summary: "Check 9 needs the whole fork text on one log line, and a long fork text breaks the 25-word limit of prose-check."
status: "open"
priority: "low"
theme: "pipeline"
---
# Backlog Entry: 0000695 - A decision log line trips the prose sentence limit

**Source feature:** 0000661-gate-write-bare-root-filename

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-30

---

## Problem

Check 9 of `ravintio-zero/scripts/build-log-check.mjs` needs a `Decision applied (initiative chart):` line that starts with the full fork text. A fork of 27 words makes a log line of 29 words. The `prose-check` commit hook then blocks `plan/current/build-log.md`, because its baseline is 0.

Step 37 of initiative 0000613 hit this. It wrapped the line in a text fence, which `prose-check` skips and the check still reads.

## Suggested Action

- Name the fenced line in the orchestrator P0 start actions, or let check 9 match on a row id.
- A test logs a fork of 27 words and commits it.

## Why Deferred

The step workaround costs one edit. A fix changes the check and the chart format, which needs its own design.
