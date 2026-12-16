---
title: "Backlog Entry: 0000928 - Docs check prints raw file names"
summary: "The check command of docs-check prints a file name with a line break as it is."
status: "open"
priority: "low"
theme: "docs-checks"
---
# Backlog Entry: 0000928 - Docs check prints raw file names

**Source feature:** 0000900-doc-trigger-guards

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

---

## Problem

`runCheck` in `ravintio-zero/scripts/docs-check.mjs` prints each file name as it is. A doc name with a newline can add an output line such as `docs-check: ok`. The exit code stays correct.

## Suggested Action

Print each name through the `shown` helper that `ship` uses. Add a test with a newline in a doc name.

## Why Deferred

The design of 0000900 covers the output of `ship` only.
