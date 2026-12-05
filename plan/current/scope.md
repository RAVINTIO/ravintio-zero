---
title: "Scope - 0000739-status-warns-uncommitted-entries"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - The status script warns about uncommitted entries

**Feature:** 0000739-status-warns-uncommitted-entries
**Version:** 0.195.0

## In Scope

- One warning line for each untracked backlog folder in the status view.
- A helper, `backlog-uncommitted.mjs`, that previews and applies the renumbering.
- One delivery rule in `roadmap-standards.md`, one ADR, and the living docs.

## Out of Scope

- Committing the renumbered entries. The coordinator lands them with a coordinator PR.
- References to an old id in tracked files.
- A web console view of the warnings.

## Deferred

Nothing deferred.
