---
title: "Backlog Entry: 0000797 - The Ready check ignores the claimed PR number"
summary: "A step reply can name one PR number while the ready file holds another, and the hook passes it."
status: "open"
priority: "low"
theme: "hooks"
---
# Backlog Entry: 0000797 - The Ready check ignores the claimed PR number

**Source feature:** 0000749-hook-rejects-ready-without-file

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

`check-reply-writing.mjs` passes a Ready claim when `initiative-ready.mjs --check` confirms any PR number. A reply can claim `PR #9` while the ready file holds 5. The driver queues the number in the file, so the reply then misreports the hand-off.

## Suggested Action

Compare each claimed PR number with the number in the check's confirmation line. Block the reply if they differ. A test claims a number that the ready file does not hold.

## Why Deferred

Entry 0000691 asks only that a missing ready file rejects the reply. The comparison needs its own rule for a reply that names more than one PR.
