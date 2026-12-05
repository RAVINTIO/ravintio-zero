---
title: "Postmortem: 2026-12-05 - serial seen record outlives a step"
summary: "A blameless record of why one serial record could drop a later step's repeated line, and the actions that close the gap."
status: "closed"
---
# Postmortem: 2026-12-05 - serial seen record outlives a step

**Trigger:** P2 self-correction
**Feature:** 0000735-watcher-relays-every-event
**Date:** 2026-12-05

## Summary

The first watcher change kept one serial record for the whole process. A later step's line with the same text printed nothing. The review in P2 found it before a merge.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T01:17:32Z | The plan states one record for the serial path | commit 4fbdf930, docs/adr/0382-watcher-counts-seen-events.md |
| 2026-12-05T01:22:17Z | The first suite covers one serial log only | commit 4c8ae7f7 |
| 2026-12-05T01:25:15Z | The change lands with one serial record | commit cb4ad1ca |
| 2026-12-05T01:28:51Z | The build log records the rework after the review | commit 3ab35226 |
| 2026-12-05T01:29:14Z | A failing case for a second serial log lands | commit 0263e40c |
| 2026-12-05T01:30:34Z | The fix keeps one record for each build log heading | commit 19a04269 |

First missed chance to catch it: the plan, which gave the record no reset point.

## 5 whys

1. A later step's repeated stop could print no event line.
2. The serial record lasted across the build logs of every step.
3. The decision record named one serial record and no point that resets it.
4. No requirement or test covered a second step on the serial path.
5. The plan skill asks for no reset point or criterion for state that a long-running script keeps.

**Gap:** the plan rules name no reset point for state in a long-running script.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Keep one serial record for each build log heading | done | ravintio-zero | ravintio-zero/scripts/initiative-watch.mjs | test-0000735-req-001-watcher-events.sh | 19a04269 |
| preventive | Make a plan name when long-running script state resets | filed | ravintio-zero | the plan skill | a suite on the rule text | 0000755 |
| detective | none, because the P2 improvement review already found the fault before a merge | none | ravintio-zero | none | none | none |
