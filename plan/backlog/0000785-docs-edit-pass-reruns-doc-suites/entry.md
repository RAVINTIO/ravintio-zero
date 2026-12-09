---
title: "Backlog Entry: 0000785 - The docs edit pass reruns the checks of each edited doc"
summary: "The docs edit pass ends on the prose check alone, so an edit can break a suite that reads the doc."
status: "open"
priority: "medium"
theme: "pipeline"
---
# Backlog Entry: 0000785 - The docs edit pass reruns the checks of each edited doc

**Source feature:** 0000743-implement-preflight-and-linters

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The `p3-docs-edit-pass` rule ends when the prose check exits 0. A pass split item 14 of `docs/how-zero-works.md` into two sentences. `test-0000646-req-001-how-zero-works.sh` allows one sentence for each item, so the P3 full suite failed. The step spent a second full run.

## Suggested Action

Make the docs edit pass also run `docs-check.mjs check` and each suite that reads an edited doc, before the full suite starts.

## Why Deferred

It changes the validate skill, which is outside the scope of the step.
