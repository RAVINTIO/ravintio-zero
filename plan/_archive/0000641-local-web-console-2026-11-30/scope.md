---
title: "Scope - Optional local web console"
summary: "Defines explicit boundaries of what is in scope and out of scope."
status: "active"
version: "0.1.0"
---
# Scope - Optional local web console

**Skill:** [plan](../skills/ravintio-plan/SKILL.md)
**Feature:** 0000641-local-web-console
**Version:** 0.183.0

## In Scope

- Readers for the driver, steps, step detail, live log, events, merge queue, and health.
- Controls for pause request and cancel, driver start and stop, queue an item, and drain a step.
- A loopback server with a random token, an `Origin` check on every POST, and a read-only mode.
- One static page that updates through server-sent events.
- A gated run view from `plan/current/` when no initiative is active.
- Tests in both trees, an ADR, and updates to the roadmap standards and living docs.

## Out of Scope

- A merge into `main`, a direct merge of a step PR, and a tree edit while the driver holds the lock.
- A resume or a prompt into a running step session.
- HTTPS, accounts, and a remote bind.
- Setup installing or starting the console.

## Deferred

- A skill that reuses the readers. Nothing blocks on it, and the modules already allow it.
