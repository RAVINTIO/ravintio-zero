---
title: "Backlog Entry: 0000768 - Eval brief isolation keeps three medium risks"
summary: "A leftover brief process, unproven sandbox settings, and the model login variables stay open after the step 1 security review."
status: "open"
priority: "medium"
theme: "eval"
---
# Backlog Entry: 0000768 - Eval brief isolation keeps three medium risks

**Source feature:** 0000734-eval-scores-own-run

**Source phase:** P3

**Deferral source:** deliberate scope decision

**Date filed:** 2026-12-05

---

## Problem

The security review of `ravintio-zero/scripts/eval-run.mjs` left these risks open:

- A process that a brief leaves running could swap an output path between the check and the write.
- No live run shows how a real `claude` applies the sandbox and permission settings in a brief clone.
- A brief keeps the model login variables. It can also read files outside the clone, other than three credential folders.

## Suggested Action

Stop the process group of each brief before the runner reads its results. Run one live eval that tries a write outside the clone and a network call. Decide which variables a brief needs and pass only those.

## Why Deferred

The live run costs model calls, which the chart barred in step 1. The other two changes need their own design.
