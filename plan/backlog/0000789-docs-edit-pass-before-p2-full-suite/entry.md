---
title: "Backlog Entry: 0000789 - The docs edit pass runs before the P2 full suite"
summary: "A docs edit in P3 makes the P2 full run stale, so a step pays for a second full run."
status: "open"
priority: "medium"
theme: "pipeline-speed"
---
# Backlog Entry: 0000789 - The docs edit pass runs before the P2 full suite

**Source feature:** 0000745-late-reply-test-marker

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

Source retrospective: `plan/retrospectives/0000745-late-reply-test-marker-2026-12-05.md`.

---

## Problem

Step 12 of initiative 0000733 finished the P2 full suite on the final code. The P3 docs edit pass then changed 3 sentences in two docs. `suite-reuse.mjs` could no longer reuse the P2 run, so P3 spent about 36 minutes on a second full run.

## Suggested Action

Run the docs edit pass before the P2 full suite starts. P3 can then reuse that run if nothing else changes. Entry 0000785 covers the suites that read an edited doc.

## Why Deferred

It changes the implement and validate skills, which are outside the scope of a test change.
