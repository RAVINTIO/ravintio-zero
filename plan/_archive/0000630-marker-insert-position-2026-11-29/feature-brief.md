---
title: "Feature Brief - Marker script inserts inside the phase block"
summary: "build-log-mark.mjs writes marker lines above the divider that precedes the Summary heading."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Marker script inserts inside the phase block

**Feature ID:** 0000630-marker-insert-position

## Business Goal

`build-log-mark.mjs` writes `RED:`, `GREEN:`, and `Done:` lines after the `---` divider that precedes `## Summary`. That puts them outside the newest phase block. A later insert that anchors on `---` plus `## Summary` then finds no match and writes nothing without an error. The script must place each line inside the newest phase block.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Marker insert position | As a step session, I append a marker with `build-log-mark.mjs`, so that the line stays inside the newest phase block | must-have | 1 |

## Scope Boundaries

### In Scope
- `build-log-mark.mjs` inserts a line above the divider that precedes `## Summary`.
- One test shows the line lands above that divider.

### Out of Scope
- Changes to `build-log-check.mjs`.
- Logs with no `## Summary` heading keep the append-at-end rule.

## Acceptance Criteria

- [ ] A test shows a marker line lands above the divider that precedes `## Summary`.
- [ ] A log with no divider before `## Summary` still gets the line before that heading.
- [ ] Existing marker script tests pass.

Source: backlog entry 0000593.
