---
title: "Backlog Entry: 0000853 - Chart checks added keys against the keymap"
summary: "The chart clarity check does not compare a key that a step adds with the keys the product already binds."
status: "open"
priority: "medium"
theme: "initiative-chart"
---
# Backlog Entry: 0000853 - Chart checks added keys against the keymap

**Source feature:** 0000100-copy-and-paste-in-the-tui

**Source phase:** P0

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-07

---

## Problem

A chart for the `ccl` repo bound the key `c` to copy in step 2 of initiative 0000096. The `keys.Close` binding in `src/tui/keys.go` of that repo already used `c` to close a session. The chart clarity check reads the backlog entry for a problem, an outcome, and one observable condition. It never looks at the keys that the product already binds. The step stopped at P0 with a `Blocked:` line and waited about 4 hours 40 minutes for the human.

## Suggested Action

Add a check to the Chart section of `ravintio-zero/standards/roadmap-standards.md`. If a backlog entry adds a key, shortcut, flag, or command name, Chart greps the product for the existing bindings and lists each clash. Chart then asks the human to pick a name for the new binding before it takes the confirmation.

## Why Deferred

Source retrospective: `plan/retrospectives/0000100-copy-and-paste-in-the-tui-2026-12-07.md` in the `ccl` repo. The pack repo is outside the active step. The step fixed its own clash with a `## Decisions` row, and the pack change needs its own design decision.
