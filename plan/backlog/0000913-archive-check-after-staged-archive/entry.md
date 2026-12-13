---
title: "Backlog Entry: 0000913 - Archive check after a staged archive"
summary: "archive-check.mjs exits 1 when the archive is already committed, and git rm refuses a changed plan/current folder."
status: "open"
priority: "low"
theme: "ship"
---
# Backlog Entry: 0000913 - Archive check after a staged archive

**Source feature:** 0000883-ids-stay-unique-during-a-run

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-13

---

## Problem

During ship, `git rm -r -q plan/current` refused while `plan/current/build-log.md` held an unstaged edit. The agent then committed the archive and removed the folder in two commits. `archive-check.mjs` then exited 1 on the removal commit, because the index deleted `plan/current/` and added nothing under `plan/_archive/`. Source: the retrospective `plan/retrospectives/0000883-ids-stay-unique-during-a-run-2026-12-13.md`.

## Suggested Action

Let `archive-check.mjs` pass when HEAD already holds the archive folder. Tell the ship skill to stage every edit to `plan/current/` before the copy.

## Why Deferred

The fix touches the ship skill and its check script, which this step does not edit.
