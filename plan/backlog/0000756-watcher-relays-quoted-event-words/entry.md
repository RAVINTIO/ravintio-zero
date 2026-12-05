---
title: "Backlog Entry: 0000756 - The watcher relays prose that only quotes an event word"
summary: "A build log line that quotes Blocked: inside a sentence prints as an event."
status: "open"
priority: "low"
theme: "initiative"
---
# Backlog Entry: 0000756 - The watcher relays prose that only quotes an event word

**Source feature:** 0000735-watcher-relays-every-event

**Source phase:** P4

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-05

---

## Problem

A live watcher run on 2026-12-05 printed two Scope Lock lines of another step as events. Each line only quoted `Blocked:` inside a sentence. The step then added code marks, and the new text printed again. `eventLine` in `ravintio-zero/scripts/initiative-watch.mjs` accepts the word anywhere in a line.

Source retrospective: `plan/retrospectives/0000735-watcher-relays-every-event-2026-12-05.md`.

## Suggested Action

Print an event only if the word starts the line, after a time, a phase prefix, or a list mark. Keep every form that real steps write.

## Why Deferred

The behaviour predates this change, and a tighter match needs its own tests against real build logs.
