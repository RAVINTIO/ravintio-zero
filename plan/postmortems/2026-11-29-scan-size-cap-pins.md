---
title: "Postmortem: 2026-11-29 - scan size cap pins"
summary: "A new cause in the test impact scan broke the scan size cap in seven suites, so the step raised each cap."
status: "closed"
---
# Postmortem: 2026-11-29 - scan size cap pins

> Path: `plan/postmortems/2026-11-29-scan-size-cap-pins.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000620-scan-cause-anchor-edits
**Date:** 2026-11-29

## Summary

The new `Anchor edit` cause raised the scan from 21 to 22 lines. Seven suites cap the scan at 21, so each one failed until the step raised its cap. The plan listed all seven, and the fix cost about 3 minutes.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T10:50:53Z | The plan listed the seven cap suites under `## Test impact` | `plan/current/execution-plan.md`, row Size cap |
| 2026-11-29T10:51:43Z | The step added the cause to the reference file | commit a069d19b |
| 2026-11-29T10:51:43Z | The new suite found the seven cap suites at 21 | suite output of the run before commit 5becb54a |
| 2026-11-29T10:54:34Z | The step raised each cap to 22 in both trees and the suites passed | commit 5becb54a |

First missed chance to catch it: none. The P1 scan named the seven suites before any edit.

## 5 whys

1. Seven suites failed after the cause landed.
2. Each suite counts the scan lines against a cap of 21.
3. The new cause added the 22nd line.
4. Each suite holds the cap as its own literal number.
5. No helper holds the cap once, so each new cause edits seven suites in two trees.

**Gap:** The scan size cap has no single home, so a new cause needs 14 file edits.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Raise each cap from 21 to 22 in both test trees | done | step 7 | `ravintio-zero/tests/` and `src/ravintio-zero/tests/` | The seven suites pass | commit 5becb54a |
| preventive | Move the cap into one helper that every suite reads | filed | backlog | `ravintio-zero/tests/helpers/` | A test that bans a literal scan cap | 0000666 |
| detective | none, because the P1 scan and the new suite both named the seven suites before the full run | none | none | none | none | none |
