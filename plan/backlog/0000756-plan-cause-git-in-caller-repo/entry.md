---
title: "Backlog Entry: 0000756 - A plan scan cause for git run in a caller's repo"
summary: "A plan must treat repo content and git config as untrusted input when a script runs git in a folder the caller names."
status: "open"
priority: "medium"
theme: "plan"
---
# Backlog Entry: 0000756 - A plan scan cause for git run in a caller's repo

**Source feature:** 0000738-reserve-ids-against-base

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

`reserve-id.mjs` gained a git network read in the repo of a counter file that the caller names. The plan listed the branch name and the counter as untrusted input. It did not list the repo's own git config. A tracked folder posing as a bare repository could run a command. The P3 security review found it. See `plan/postmortems/2026-12-05-base-read-trusted-repo-config.md`.

## Suggested Action

Add a cause to `ravintio-plan/references/test-impact-causes.md`. Apply it if a unit runs git in a folder that a caller names. The plan then adds a test with an embedded bare repository.

## Why Deferred

The change edits the plan skill, which is outside this run.
