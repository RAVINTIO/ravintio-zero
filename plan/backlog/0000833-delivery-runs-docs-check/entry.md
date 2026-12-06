---
title: "Backlog Entry: 0000833 - I-E Delivery runs the docs check on the whole initiative"
summary: "Each step's ship checks its own diff. Nothing checks the docs after the reshape folds admin commits in."
status: "open"
priority: "medium"
theme: "docs"
---
# Backlog Entry: 0000833 - I-E Delivery runs the docs check on the whole initiative

**Source feature:** 0000733-high-and-medium-backlog

**Source phase:** I-C Run

**Deferral source:** coordinator finding on 2026-12-05, initiative 0000733

---

## Problem

Ship runs `docs-check.mjs ship --base origin/{base}` for each step. I-E Delivery runs no docs check. An admin commit folded in at reshape, or drift across steps, can leave a doc out of date.

## Wanted outcome

- I-E Delivery runs `docs-check.mjs check` and `docs-check.mjs ship --base origin/main` on the reshaped branch before the PR.
- The roadmap standards name the check, and a breach stops delivery.

## Tests

- A suite checks that the roadmap standards and the initiative skill name the delivery docs check.

## Why Deferred

The coordinator found it while answering a question about living docs.
