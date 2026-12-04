---
title: "Backlog Entry: 0000716 - The status script reads the remote initiative branch"
summary: "initiative-status.mjs counts merged steps from the local checkout, so its count lags while the driver merges steps on the remote."
status: "open"
priority: "low"
theme: "initiative-tooling"
---
# Backlog Entry: 0000716 - The status script reads the remote initiative branch

**Source feature:** claude-code-launcher initiative 0000076

**Source phase:** I-E Delivery

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-03

---

## Problem

During initiative 0000076 in claude-code-launcher, `initiative-status.mjs` reported fewer merged steps than GitHub showed. The script reads the local checkout of the initiative branch. The driver merges each step on `origin` and doesn't update that checkout, so the count lags until the coordinator pulls.

Source: claude-code-launcher retrospective `plan/retrospectives/0000076-tui-projects-and-colour-initiative-2026-11-30.md`, initiative question 4.

## Suggested Action

Fetch the initiative branch and count merged steps from `origin/{branch}`. A test merges a step on a bare remote and checks that the count includes it with no pull.

## Why Deferred

The change edits a pack script, which a claude-code-launcher step must not edit.
