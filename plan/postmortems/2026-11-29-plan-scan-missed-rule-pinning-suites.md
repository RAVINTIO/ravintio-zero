---
title: "Postmortem: 2026-11-29 - plan scan missed rule-pinning suites"
summary: "Two suites pin skill text by rule id. The plan scan did not list them, so CI failed after the local impact run passed."
status: "closed"
---
# Postmortem: 2026-11-29 - plan scan missed rule-pinning suites

> Path: `plan/postmortems/2026-11-29-plan-scan-missed-rule-pinning-suites.md`. Written by `ravintio-postmortem`.
> Blameless: a cause names a gap in a process, check, standard, or tool. Never name a person or an agent.
> Copy no credential from a log. Name the file and the line instead.

**Trigger:** P2 self-correction
**Feature:** 0000634-fast-baseline-command
**Date:** 2026-11-29

## Summary

Two CI shards of PR 289 failed on suites that pin the old wording of two skill rules. The local impact run passed, because the plan never listed those suites.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-11-29T22:44 | The plan listed 16 impact suites for the rule edits. | `plan/current/execution-plan.md` section Test impact |
| 2026-11-29T22:46 | U2 reworded the P2 full suite rule and the P3 test step. | commit 1052ddb7 |
| 2026-11-29T23:13 | The agent ran the 18 listed suites in a clean clone and all passed. | build-log line `Tests run: clean clone of HEAD` |
| 2026-11-29T23:21 | CI shards 1 and 2 failed on the two unlisted suites. | CI run 46322333629, lines `FAIL: rule implement-full-suite-once lacks` |
| 2026-11-29T23:22 | The agent restored the pinned phrases. | commit e5cfbe82 |

First missed chance to catch it: the P1 Test impact scan. It greps for file names and causes, and it has no cause for a suite that reads a rule by id.

## 5 whys

1. CI failed two suites after the local impact run passed.
2. The two suites were not in the impact list.
3. The scan finds suites by file name and by listed cause, and these suites name only a rule id.
4. `test-impact-causes.md` has an anchor-edit cause for byte caps, but none for a phrase pin through `assert_rule`.
5. No step in P1 or P3 lists suites by the rule ids that the unit edits.

**Gap:** the Test impact scan has no cause for a suite that pins a rule by id.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | The agent restored the pinned phrases in both skills. | done | step 21 | `src/ravintio-zero/skills/ravintio-implement/SKILL.md` | `test-0000519-req-002-p2-docs-timing.sh` | e5cfbe82 |
| preventive | Add a scan cause that greps `assert_rule {id}` for each edited rule. | filed | pack maintainer | `src/ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | review | 0000684 |
| detective | none, because CI already found the failure on the first run. | none | none | none | none | none |
