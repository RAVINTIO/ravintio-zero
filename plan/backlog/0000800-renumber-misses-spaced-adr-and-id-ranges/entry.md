---
title: "Backlog Entry: 0000800 - The ID renumber misses some ADR references"
summary: "A renumber left ADR numbers written with a space in code comments, and left the end of an ID range."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000800 - The ID renumber misses some ADR references

**Source feature:** 0000737-driver-live-stops-and-resumes

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

`renumberCollisions` in `ravintio-zero/scripts/id-collisions.mjs` rewrites `ADR-{id}` but not `ADR {id}`. Step 4 of initiative 0000733 had to fix the spaced form by hand in two scripts and two suites. The PR body and the changelog also held a range of backlog IDs, `0000788 to 0000792`. The renumber left both ends unchanged.

## Suggested Action

Match `ADR {id}` in the lines that the PR added. Print a warning for each added line that still holds an old ID after the renumber.

## Why Deferred

The change edits a script that the merge queue uses, outside this run.
