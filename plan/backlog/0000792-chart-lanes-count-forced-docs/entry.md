---
title: "Backlog Entry: 0000792 - Chart lanes leave out forced doc edits"
summary: "Two steps in different lanes both had to edit one flow doc, and one PR conflicted."
status: "open"
priority: "medium"
theme: "initiative"
---
# Backlog Entry: 0000792 - Chart lanes leave out forced doc edits

**Source feature:** 0000744-runner-named-suites

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

Steps 11 and 13 of initiative 0000733 ran at once in different lanes. Both edited the implement skill. The ship docs check then made both edit `docs/how-zero-works.md`, and PR 321 conflicted after its archive. Postmortem `plan/postmortems/2026-12-05-forced-doc-edit-conflicts-after-archive.md` records it.

## Suggested Action

Make Chart read the `update_when` globs in `docs/manifest/` when it sets lanes. As an alternative, let the merge queue resolve a numbered list conflict in that doc.

## Why Deferred

Step 11 changes the test runner.
