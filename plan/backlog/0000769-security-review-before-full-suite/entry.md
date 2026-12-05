---
title: "Backlog Entry: 0000769 - The security review runs before the P3 full suite"
summary: "P3 starts the full suite beside the security review, so a security fix leaves the full run stale."
status: "open"
priority: "low"
theme: "pipeline-speed"
---
# Backlog Entry: 0000769 - The security review runs before the P3 full suite

**Source feature:** 0000734-eval-scores-own-run

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

Source retrospective: `plan/retrospectives/0000734-eval-scores-own-run-2026-12-05.md`.

---

## Problem

Step 1 of initiative 0000733 started the P3 clean-clone suite and the security review together. The review ended first and led to fixes. The suite then ran for about 30 more minutes on the old commit. The final commit had targeted suites and CI only.

## Suggested Action

Let P3 run the security review and its fixes first, and start the full suite on the final commit.

## Why Deferred

The change edits the validate skill, which step 1 does not touch.
