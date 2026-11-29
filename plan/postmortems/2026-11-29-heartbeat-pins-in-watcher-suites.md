---
title: "Postmortem: 2026-11-29 - heartbeat pins in watcher suites"
summary: "Two watcher suites pinned the heartbeat prefix that the no-build-log heartbeat changed, so the step updated the pins."
status: "closed"
---
# Postmortem: 2026-11-29 - heartbeat pins in watcher suites

> Path: `plan/postmortems/2026-11-29-heartbeat-pins-in-watcher-suites.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000622-restart-refreshes-stale-worktree
**Date:** 2026-11-29

## Summary

REQ-003 changed the heartbeat of a step with no build log from `step {n}, phase none` to `step {n}: no build log yet`. Two suites asserted the old `heartbeat: step N,` prefix and failed. The step updated three pins.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T20:31:22Z | The REQ-003 test went RED | build log, `RED: REQ-003` line |
| 2026-11-29T20:33:50Z | The watcher suites ran after the change and two failed | build log, `GREEN: REQ-003` line |
| 2026-11-29T20:33:50Z | The step updated the pins and logged a `Rework:` line | commit 830b2b08 |

First missed chance to catch it: the plan's Test impact scan. It listed the watcher suites but not the pinned prefix.

## 5 whys

1. Two watcher suites failed after the REQ-003 change.
2. They asserted `heartbeat: step N,` and the new line reads `heartbeat: step N:`.
3. The plan named the suites by file and said they match heartbeat lines, but it never named the pin.
4. The Output order cause tells the plan to list suites that match line text, with no rule to write the pinned text.
5. The chart rule for an edited pin requires a `Rework:` line and a postmortem until step 16 adds the `Pin update:` marker.

**Gap:** A planned pin edit costs a postmortem until the `Pin update:` marker exists.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Update the three pins to `heartbeat: step N:` | done | step 9 | `ravintio-zero/tests/test-0000354-req-005-watcher-wait.sh` and `ravintio-zero/tests/test-0000450-req-002-watcher-events.sh` | Both suites pass in both trees | 830b2b08 |
| preventive | none, because step 16 (0000629) builds the `Pin update:` marker for a planned pin edit | none | none | none | none | none |
| detective | none, because the impact suites found the pins in under a minute | none | none | none | none | none |
