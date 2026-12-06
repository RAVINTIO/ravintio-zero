---
title: "Backlog Entry: 0000794 - Strict mode stops a step session on a task notification"
summary: "A step session writes a timestamp to the ack file, and a later task notification then fires the strict-mode stop."
status: "open"
priority: "low"
theme: "hooks"
---
# Backlog Entry: 0000794 - Strict mode stops a step session on a task notification

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-12-05

---

## Problem

An initiative step session of another repo had no `session_id` in context at P0. The start action in `orchestrator-p0-start-actions.md` then writes a UTC timestamp to `plan/.orchestrator-ack`. Later in P0, a background task finished. Its notification fired the `UserPromptSubmit` strict-mode hook. The hook printed `STRICT MODE`, told the session to stop, and asked for the session id in the ack file. The session wrote the id and carried on. The run was source feature `0000090` in that repo. Its run retrospective, `0000090-project-names-from-path-2026-12-05.md`, names this entry.

## Suggested Action

Give a step session the session id at start, or make the strict-mode hook stay quiet on a task notification. A test sends a notification to a session whose ack holds a timestamp.

## Why Deferred

The fix belongs to the pack. The run that found it works in a consumer repo.
