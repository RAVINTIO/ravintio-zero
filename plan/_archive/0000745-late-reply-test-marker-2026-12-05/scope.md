---
title: "Scope - The late-reply test waits on a marker"
summary: "Defines what the run changes and what it leaves alone."
status: "active"
version: "0.1.0"
---
# Scope - The late-reply test waits on a marker

**Feature:** 0000745-late-reply-test-marker
**Version:** 0.199.0

## In Scope

- The late reply case of `test-0000320-req-004-final-reply-prefix.sh` in `src/ravintio-zero/tests/` and `ravintio-zero/tests/`
- One sentence on the case in the tests section of `docs/architecture-overview.md`

## Out of Scope

- A change to `check-reply-prefix.mjs`, its reread count, or its wait
- Other suites that use a fixed sleep

## Deferred

- Nothing deferred.
