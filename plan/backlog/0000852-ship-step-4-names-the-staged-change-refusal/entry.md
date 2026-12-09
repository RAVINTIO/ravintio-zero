---
title: "Backlog Entry: 0000852 - Ship step 4 names the staged-change refusal"
summary: "Ship Step 4 does not say how to archive when plan/current holds staged changes, or that git add needs literal paths."
status: "open"
priority: "low"
theme: "ship"
---
# Backlog Entry: 0000852 - Ship step 4 names the staged-change refusal

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-07

---

## Problem

In `ravintio-ship` Step 4, `git rm -r -q plan/current` can fail with "the following file has changes staged in the index". That happens when a file such as `build-log.md` has a staged change. The `block-forced-add` hook also blocks `git add` with a shell variable, such as an archive path held in a variable. The archive commands then need two attempts.

Seen in claude-code-launcher, step 1 of initiative 0000096. The retrospective is `plan/retrospectives/0000099-sessions-match-by-session-id-2026-12-07.md` in that repo.

## Suggested Action

Say in Step 4 to commit the `plan/current` changes first, or to run `git rm -r -q --cached plan/current` and then remove the folder. Also say to write literal paths in `git add`. The check: a ship run in a step worktree archives with no failed command.

## Why Deferred

Found during a run of another repo. The fix belongs in the pack.
