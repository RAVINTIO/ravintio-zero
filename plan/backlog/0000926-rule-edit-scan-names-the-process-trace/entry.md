---
title: "Backlog Entry: 0000926 - The rule edit scan names the process trace"
summary: "The Test impact scan lists the trace fixture only under living doc edits, so a rule edit misses it."
status: "open"
priority: "low"
theme: "plan"
---
# Backlog Entry: 0000926 - The rule edit scan names the process trace

**Source feature:** 0000899-archived-chart-paths-and-activation

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

---

## Problem

Step 23 edited the text of `rm-delivery-steps`. The full suite then failed on `how-zero-works-trace.tsv`, which pins a hash of that rule. `references/test-impact-causes.md` in the plan skill names the trace only under the living doc edit cause.

## Suggested Action

The rule edit cause also tells the plan to grep `how-zero-works-trace.tsv` for each edited anchor.

## Why Deferred

The fix edits a plan skill reference, which is outside the design of step 23.
