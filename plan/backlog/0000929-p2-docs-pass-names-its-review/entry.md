---
title: "Backlog Entry: 0000929 - P2 docs pass names its review"
summary: "The P2 docs pass rule points to the P3 rule for its scope and never names the fresh-context review."
status: "open"
priority: "medium"
theme: "phases"
---
# Backlog Entry: 0000929 - P2 docs pass names its review

**Source feature:** 0000900-doc-trigger-guards

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-16

Filed by `plan/retrospectives/0000900-doc-trigger-guards-2026-12-16.md`.

---

## Problem

Rule `implement-docs-pass-before-suite` takes its scope and loop from `p3-docs-edit-pass`. Its text does not name the fresh-context review. In step 24, the P2 pass ran the scripts only. The P3 review then edited three docs, and the full suite ran a second time.

## Suggested Action

Name the fresh-context review in the P2 rule, in `ravintio-implement/references/implement-docs.md`. Add a text test for it.

## Why Deferred

The design of 0000900 covers three guard changes only.
