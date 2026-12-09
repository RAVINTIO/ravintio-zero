---
title: "Backlog Entry: 0000856 - Plan scan lists line-window pins and edits after a human stop"
summary: "The P1 test impact scan misses suites that read a fixed line window, and it lists no edits for the answer to a planned human stop."
status: "open"
priority: "medium"
theme: "plan-skill"
---
# Backlog Entry: 0000856 - Plan scan lists line-window pins and edits after a human stop

**Source feature:** 0000840-driver-watcher-report-stops

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-09

---

## Problem

Step 21 lost two full-suite runs to gaps in the P1 plan. A suite read the first 200 lines of `initiative-run.mjs`, and a longer header pushed its target past that window. The plan also named a human stop for `SHARED_DOCS` but listed none of the edits that follow the answer. The approval changed a suite, an ADR, the standards, and four reports. See `plan/postmortems/2026-12-09-driver-header-pin-failed-in-full-suite.md` and `plan/postmortems/2026-12-09-shared-docs-approval-needed-test-and-doc-rework.md`.

## Suggested Action

Add two steps to the plan skill. First, grep the tests for fixed line windows on each file that the step edits. Second, for each planned human stop, list the edits that follow each possible answer. Third, tell P3 to run the full suite detached, because a task time limit stopped two runs of about 40 minutes.

## Why Deferred

It changes the plan skill and needs its own design decision. It does not block step 21.
