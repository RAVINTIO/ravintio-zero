---
title: "Scope - 0000900-doc-trigger-guards"
summary: "What the step builds and what it leaves alone."
status: "active"
version: "0.1.0"
---
# Scope - 0000900-doc-trigger-guards

**Feature:** 0000900-doc-trigger-guards

## In Scope

- The manifest read of `docs-check.mjs ship`.
- The `s` flag in `globToRegex`, and escaped file names in the `ship` output.
- The PR number compare in the Ready check.

## Out of Scope

- The working tree reads of `docs-check.mjs check`.
- The writing check of the reply hook.
- PR numbers written as words, such as `pull request 9`.

## Deferred

Nothing deferred.
