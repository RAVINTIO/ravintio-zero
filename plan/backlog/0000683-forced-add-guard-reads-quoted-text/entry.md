---
title: "Backlog Entry: 0000683 - The forced-add guard reads quoted text as a git add segment"
summary: "block-forced-add blocked a gh pr create call because a quoted title held the words git add and the body path was a variable."
status: "open"
priority: "low"
theme: "hooks"
---
# Backlog Entry: 0000683 - The forced-add guard reads quoted text as a git add segment

**Source feature:** 0000636-ship-literal-add-paths
**Source phase:** P4 Ship
**Deferral source:** discovered mid-flight
**Date filed:** 2026-11-29

---

## Problem

Step 23 raised its PR with `gh pr create --title "{title}" --body-file {variable}`. The title held the words `git add`. The `block-forced-add` hook read the quoted words as a `git add` segment and blocked the call, because the same call held a variable. The call runs no `git add`. Step 23 retried with a literal path. The retrospective of step 23 filed this entry.

## Suggested Action

Make the hook ignore text inside a quoted argument of a command that is not `git`. A test covers a `gh pr create` call with `git add` in the title and a variable in the body path. The hook keeps blocking every real `git add` or `git stage` segment with a variable or a forced flag.

## Why Deferred

The fix edits a fail-closed hook. It is outside step 23, which edits ship skill text only. The change narrows a false positive, and the owner must confirm that it widens no real block.
