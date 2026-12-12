---
title: "Backlog Entry: 0000822 - A parallel merge fails the closing push"
summary: "A step that merges during another step's closing push makes the backlog index stale, and the step has no allowed fix."
status: "open"
priority: "high"
theme: "initiative"
---
# Backlog Entry: 0000822 - A parallel merge fails the closing push

**Source feature:** 0000092-script-renders-the-tui-images (repo claude-code-launcher)

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-06

---

## Problem

Two concurrent steps each deleted one backlog entry. One step merged between the first CI run and the closing push of the other. CI tests the merge of the PR head and the base. That merge combined both copies of `plan/backlog/index.md` with no conflict, and the result was stale. The job `validate-branch` failed on `backlog-index.mjs --check` (PR 71 of the source repo, run 47599097203). Item 7 of I-D Advance in `ravintio-zero/standards/roadmap-standards.md` forbids any push after that failure. The merge queue rebuilds the index after its base merge, but the step never reaches the queue. The step stops for the human.

## Suggested Action

Give I-D Advance a fix for a failure that only a shared file causes. For example, the step merges the initiative branch, rebuilds the shared files with `shared-files.mjs`, and pushes once more. A test covers two steps that each delete an entry.

## Why Deferred

The fix changes a pack standard, and the source run builds a script in another repo.
