---
title: "Backlog Entry: 0000680 - Check 13 counts a merged base commit"
summary: "Check 13 of build-log-check.mjs lists added..HEAD without first-parent, so a merged base commit can trip it as check 10 did."
status: "open"
priority: "medium"
theme: "build-log-check"
---
# Backlog Entry: 0000680 - Check 13 counts a merged base commit

**Source feature:** 0000628-scan-cause-renumbered-list

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-11-29

---

## Problem

Step 15 fixed check 10 of `ravintio-zero/scripts/build-log-check.mjs` so a commit that arrives through a merge never counts. Check 13 reads a similar commit range for each phase's artefacts. A merged base commit can move its first-commit time and trip it. Source retrospective: `plan/retrospectives/0000628-scan-cause-renumbered-list-2026-11-29.md`.

## Suggested Action

Give check 13 the same `--first-parent --no-merges` range as check 10. Add a fixture with a merged base commit to its suite in both trees.

## Why Deferred

The queue item named check 10 only. Check 13 needs its own fixture and review.
