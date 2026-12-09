---
title: "Postmortem: 2026-12-06 - A new anchor split an existing rule"
summary: "An anchor added on item 2 of a list cut the text that two suites read from the anchor on item 1."
status: "open"
---
# Postmortem: 2026-12-06 - A new anchor split an existing rule

> Path: `plan/postmortems/2026-12-06-new-anchor-split-an-existing-rule.md`. Written by `ravintio-postmortem`.

**Trigger:** P2 self-correction
**Feature:** 0000753-trace-process-reference
**Date:** 2026-12-06

## Summary

The anchor `rm-delivery-retro` on item 2 of the delivery list ended the text of `rm-delivery-steps`. Two suites failed in the first full run. The fix cost one extra full run of about 35 minutes.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-06T13:49:10Z | The targeted suites pass and the build log records them | build-log line `Tests run: REQ-003` |
| 2026-12-06T14:46:05Z | The first full run fails two suites that read `rm-delivery-steps` | build-log line `Rework: anchors-initiative` |
| 2026-12-06T14:46:09Z | The step removes the anchor and maps step 24 to `rm-delivery-steps` | commit bfb9bf76 |
| 2026-12-06T15:21:25Z | The second full run passes | build-log line `Tests run: full suite: 635 passed, 0 failed` |

First missed chance to catch it: the Test impact scan of P1. It has no cause for an anchor placed inside an anchored rule.

## 5 whys

1. The full run failed after the targeted suites passed.
2. Two suites read `rm-delivery-steps` and found text missing.
3. The new anchor ended the rule text early, because the rule runs to the next anchor.
4. No scan cause greps for suites that read the enclosing rule of a new anchor.
5. The `Anchor edit` cause in the plan skill covers caps, renders, and ratchets only.

**Gap:** the plan scan lacks a grep for `assert_rule` on the rule that a new anchor splits.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Remove the anchor and share `rm-delivery-steps` for steps 23 and 24 | done | step 20 | `ravintio-zero/standards/roadmap-standards.md` | `test-0000204-req-002-hooks-and-reads.sh` | bfb9bf76 |
| preventive | Extend the anchor edit cause to grep for `assert_rule {enclosing id}` | filed | pack maintainer | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | a plan skill text suite | 0000849 |
| detective | none, because the full suite run before P2 closes found the failure | none | step 20 | none | none | none |
