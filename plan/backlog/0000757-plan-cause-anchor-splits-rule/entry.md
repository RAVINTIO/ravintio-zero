---
title: "Backlog Entry: 0000757 - A new rule anchor can split the rule above it"
summary: "The anchor edit cause does not say that a rule's text runs to the next anchor, so a bullet in the wrong place cuts it."
status: "open"
priority: "low"
theme: "plan"
---
# Backlog Entry: 0000757 - A new rule anchor can split the rule above it

**Source feature:** 0000738-reserve-ids-against-base

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

A new anchored bullet in `roadmap-standards.md` went between the bullets of `rm-filing-draft`. That rule then lost three key terms, and `test-0000043-req-001-roadmap-drafts.sh` failed. The anchor edit cause in `test-impact-causes.md` does not warn about the placement.

## Suggested Action

Add one sentence to the anchor edit cause. A new anchor goes after the last bullet of the rule above it.

## Why Deferred

The change edits the plan skill, which is outside this run.
