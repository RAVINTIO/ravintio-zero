---
title: "Backlog Entry: 0000918 - A docs unit logs RED before any check failed"
summary: "build-log-mark.mjs accepts a RED line for a docs unit with no earlier failed check."
status: "open"
priority: "low"
theme: "build-log"
---
# Backlog Entry: 0000918 - A docs unit logs RED before any check failed

**Source feature:** 0000898-chart-checks

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-15

---

## Problem

The rule `implement-docs-red` says a docs unit logs `RED:` only after a real check fails. In step 22, `build-log-mark.mjs RED U2` logged the line before any check had failed, and the script gave no warning. The check failed later, so the log held the wrong order.

Source: retrospective `plan/retrospectives/0000898-chart-checks-2026-12-15.md`.

## Suggested Action

Have `build-log-mark.mjs` print a warning when a docs unit logs `RED:` and the log holds no earlier `Skipped: RED` line or failed-check note. The warning must not widen what the script accepts today.

## Why Deferred

The change needs a design choice about what counts as a failed check. It sits outside the four entries of step 22.
