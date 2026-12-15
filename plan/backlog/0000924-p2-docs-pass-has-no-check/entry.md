---
title: "Backlog Entry: 0000924 - The P2 docs edit pass has no check"
summary: "A run can skip the docs edit pass before the P2 suite, and no check reports it."
status: "open"
priority: "low"
theme: "pipeline-records"
---
# Backlog Entry: 0000924 - The P2 docs edit pass has no check

**Source feature:** 0000897-ship-template-and-test-writer-text

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-15

---

## Problem

The rule `implement-docs-pass-before-suite` asks for a docs edit pass before the P2 full suite. It sits in a reference file, and no check reads the build log for it. This run started the suite with no pass. The P3 pass then edited an ADR, so P3 ran the suite a second time. The record is `plan/retrospectives/0000897-ship-template-and-test-writer-text-2026-12-15.md`.

## Suggested Action

Make `build-log-check.mjs` report a P2 block that holds a full suite line and no docs pass line or skip line. A suite with such a log proves it.

## Why Deferred

The change edits a check script, which is outside the scope of step 21.
