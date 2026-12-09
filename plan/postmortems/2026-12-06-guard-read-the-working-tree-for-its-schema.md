---
title: "Postmortem: 2026-12-06 - A guard read the working tree for its schema"
summary: "Step 17 reworked its manifest compare after two gaps in the bypass list and one fixture that made two commits with one id."
status: "open"
---
# Postmortem: 2026-12-06 - A guard read the working tree for its schema

> Path: `plan/postmortems/2026-12-06-guard-read-the-working-tree-for-its-schema.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000750-ship-fails-weakened-manifest
**Date:** 2026-12-06

## Summary

The manifest compare of ship passed its first suite run with a fixture defect and two gaps. An uncommitted schema delete turned ship off, and a schema that became a link passed. Each gap needed a `Rework:` line, and none reached a merged branch.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-06T02:29:39Z | The new suite fails as planned | `RED: U-1` in `plan/current/build-log.md` |
| 2026-12-06T02:35:11Z | The suite passes after the agent fixes a fixture that made two identical commits | `GREEN: U-1` and `Rework: REQ-001` in `plan/current/build-log.md` |
| 2026-12-06T02:35:11Z | The implementer reports that an uncommitted schema delete turns ship off | `Rework: REQ-003` in `plan/current/build-log.md`, commit `88653c57` |
| 2026-12-06T03:34Z | The security review finds that a schema link passes ship | `S-001` in `plan/current/security-report.md` |
| 2026-12-06T03:35Z | The agent fixes the finding and the suite passes | commit `f272f9b2` |

First missed chance to catch it: the P1 bypass list for REQ-003. It listed manifest forms and none for the schema that gates the whole check.

## 5 whys

1. Ship passed a branch whose schema became a link.
2. The check fails only a schema with status D, and a link has status T.
3. The plan listed the bypass forms of the manifests and not those of the schema.
4. The plan rule asks for each form that the changed check reads. The check reads the schema through `existsSync`, so the schema never looked like an input.
5. The rule does not ask where the guard reads each input, so a working tree read of the schema stayed off the list.

**Gap:** the plan rule `plan-guard-bypass-list` names no step that finds the inputs which a guard reads from the working tree.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Fail ship on a schema with status T, and keep ship on after an uncommitted schema delete | done | step 17 | `src/ravintio-zero/scripts/docs-check.mjs` | `test-0000750-req-001-003-weakened-manifest.sh` | commit `f272f9b2` |
| preventive | List each working tree read of a guard in the plan bypass list | filed | plan skill | `src/ravintio-zero/skills/ravintio-plan/references/plan-rules.md` | a rule suite | 0000809 |
| detective | none, because the security review found the gap in the same run | none | none | none | none | none |
