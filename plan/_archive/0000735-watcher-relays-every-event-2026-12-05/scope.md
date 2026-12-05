---
title: "Scope - 0000735-watcher-relays-every-event"
summary: "Boundaries of the watcher fix."
status: "active"
version: "0.1.0"
---
# Scope - 0000735-watcher-relays-every-event

## In Scope

- New event detection in `initiative-watch.mjs`, on the serial and concurrent paths
- Reading a concurrent step's own archived build log
- The `--poll-ms` test aid and a new suite in both test trees
- The watcher text in the roadmap standards and the architecture overview

## Out of Scope

- The driver, the status script, and the console
- Reading events from a step worktree that the driver already removed

## Deferred

Nothing deferred.
