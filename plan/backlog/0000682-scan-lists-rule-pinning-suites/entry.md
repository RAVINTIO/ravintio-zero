---
title: "Backlog Entry: 0000682 - Plan scan lists suites that pin a rule by id"
summary: "The plan scan misses a suite that pins skill text through an assert_rule call on a rule id."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000682 - Plan scan lists suites that pin a rule by id

**Source feature:** 0000634-fast-baseline-command

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

Step 21 edited the rules `implement-full-suite-once` and `piv-p3-test-step`. The plan listed the suites that name the edited files, but it missed `test-0000519-req-002-p2-docs-timing.sh` and `test-0000383-req-001-005-test-impact-causes.sh`. Both pin phrases of those rules through `assert_rule {id}`. CI shards 1 and 2 failed on them.

## Suggested Action

Add a cause to `test-impact-causes.md`. For each edited rule anchor, grep `ravintio-zero/tests/` for `assert_rule {id}` and list each match under `## Test impact`.

## Why Deferred

The fix changes the plan skill and its cause list. It needs its own step.
