---
title: "Backlog Entry: 0000682 - run prose-check before the first commit"
summary: "A discovered-but-out-of-scope item deferred for pickup at a future discovery run."
status: "open"
priority: "low"
theme: "unsorted"
---
# Backlog Entry: 0000682 - run prose-check before the first commit

**Source feature:** 0000638-refuse-boot-file-link
**Source phase:** P4
**Deferral source:** retrospective plan/retrospectives/0000638-refuse-boot-file-link-2026-11-29.md
**Date filed:** 2026-11-29

---

## Problem

The commit hook runs the prose check and rejects a commit that adds a passive phrase or a sentence over 25 words. A step wrote its P0 to P4 records and hit the hook six times. Each rejection cost a tool call and a rewrite of one line.

## Suggested Action

Tell each phase skill to run `node ravintio-zero/scripts/prose-check.mjs check --files {new records}` after it writes a record and before it commits.

## Wanted outcome

A phase skill names the pre-commit prose check. A step that follows it sees no prose rejection from the commit hook for its own records. A test pins the sentence in each phase skill.

## Why Deferred

The step scope was one fix to the setup scripts.
