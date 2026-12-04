---
title: "Backlog Entry: 0000727 - Share one sentence and passive rule between the two prose checks"
summary: "The docs check and the prose check count sentences and passive voice with separate code."
status: "open"
priority: "low"
theme: "documentation"
---
# Backlog Entry: 0000727 - Share one sentence and passive rule between the two prose checks

**Source feature:** 0000644-governed-living-docs

**Source phase:** P4 Ship

**Deferral source:** retrospective `plan/retrospectives/0000644-governed-living-docs-2026-12-04.md`

**Date filed:** 2026-12-04

---

## Problem

`docs-rules.mjs` and `prose-rules.mjs` each split sentences and detect passive voice. A doc can pass one and fail the other.

## Wanted outcome

Both checks use one function for sentence length and one for passive voice.

## Tests

- A fixture set gives the same sentence and passive breaches from both checks.

## Why Deferred

A shared rule changes the counts in the prose baseline, which needs its own review.
