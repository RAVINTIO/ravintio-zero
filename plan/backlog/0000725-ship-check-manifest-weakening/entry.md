---
title: "Backlog Entry: 0000725 - Ship does not fail a branch that weakens a doc manifest"
summary: "A branch can add mode: starter, empty update_when, or raise a limit to pass the docs checks. Ship should report each one."
status: "open"
priority: "medium"
theme: "documentation"
---
# Backlog Entry: 0000725 - Ship does not fail a branch that weakens a doc manifest

**Source feature:** 0000644-governed-living-docs

**Source phase:** P3 Validate

**Deferral source:** security review of step 31

**Date filed:** 2026-12-04

---

## Problem

An agent can edit a manifest on its own branch to pass the checks. It can add `mode: starter`, remove an `update_when` glob, or raise a limit. Only the PR review sees the edit.

## Wanted outcome

- `docs-check.mjs ship` fails a branch that adds `mode: starter` to a manifest of the base.
- Ship prints one line for each removed `update_when` glob and each raised limit.

## Tests

- A branch that adds `mode: starter` fails ship.
- A branch that adds a manifest in starter mode through `init` passes.

## Why Deferred

Backlog entry 0000645 asked for scope checks, and manifest changes show in the PR diff.
