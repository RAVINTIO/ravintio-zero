---
title: "Backlog Entry: 0000781 - Implement and ship write the same changelog path"
summary: "The ship changelog overwrites the iteration log that implement writes at the same path."
status: "open"
priority: "low"
theme: "pipeline-records"
---
# Backlog Entry: 0000781 - Implement and ship write the same changelog path

**Source feature:** 0000091-install-stamps-the-version, in the `claude-code-launcher` repo

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

`ravintio-implement/SKILL.md` writes the iteration log to `plan/changelog/{feature-id}-{date}.md`. Step 1 of `ravintio-ship/SKILL.md` writes the PR changelog to `plan/changelog/{feature-id}-{YYYY-MM-DD}.md`. If both phases run on one date, ship replaces the iteration log. The iteration template says the two records differ. In the source run, only git history kept the iteration log.

## Suggested Action

Give the iteration log its own file name or folder. Add a test that fails if the two skills name the same path.

## Why Deferred

The gap is in the pack, and the source run was a product step.
