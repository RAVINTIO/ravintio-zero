---
title: "Backlog Entry: 0000777 - Harden the renumber helper and the base fetch"
summary: "The security review of 0000739 left one Medium, five Low, and three informational findings open."
status: "open"
priority: "medium"
theme: "initiative-tooling"
---
# Backlog Entry: 0000777 - Harden the renumber helper and the base fetch

**Source feature:** 0000739-status-warns-uncommitted-entries

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

The security report of 0000739 holds the detail, as findings S-001 to S-009. These parts matter most:

- The `--apply` fetch in `ravintio-zero/scripts/backlog-uncommitted.mjs` obeys the local `.git/config` (S-001).
- An edit from another session can be lost between the read and the write (S-002).
- The preview lists no file rewrites (S-003).
- A second run does not finish a failed rewrite (S-004).
- Unicode format characters in a folder name reach the output (S-005).
- With no `origin` remote, `git fetch` reads a folder named `origin`. `reserve-id.mjs` has the same fault (S-006).

## Suggested Action

Read each file again before its write, list rewrites in the preview, and require a `remote.origin.url` value before a fetch. Widen the character filter.

## Why Deferred

No finding is Critical or High, so none blocks the step. S-006 and S-007 also touch `reserve-id.mjs`, which the design does not list.
