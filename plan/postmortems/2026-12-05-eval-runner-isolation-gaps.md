---
title: "Postmortem: 2026-12-05 - Eval runner isolation gaps found at validation"
summary: "A blameless record of two high isolation gaps that passed discovery, planning, and implementation."
status: "closed"
---
# Postmortem: 2026-12-05 - Eval runner isolation gaps found at validation

**Trigger:** P2 self-correction
**Feature:** 0000734-eval-scores-own-run
**Date:** 2026-12-05

## Summary

The first runner change passed its tests but did not contain a brief. An inherited `GIT_DIR` reached the source repo, and the runner followed links that a brief could plant. No release held the gap.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T01:18Z | The plan set three requirements with no abuse case for the brief process | `plan/current/requirements/`, commits before 62db9eb7 |
| 2026-12-05T01:22Z | Both units passed their tests | build log `Done: U2` line |
| 2026-12-05T02:26Z | The security review started | build log P3 block |
| 2026-12-05T02:33Z | The build log recorded three rework lines | build log `Rework:` lines |
| 2026-12-05T02:34Z | The fix landed with 43 passing assertions | commit e93b5352 |

First missed chance to catch it: the plan phase, which could have listed what the brief process receives and leaves behind.

## 5 whys

1. The runner could write to the source repo and follow planted links.
2. No requirement or test covered a hostile environment or a hostile output folder.
3. The requirements described the clean clone and not what the brief process could do.
4. The plan phase has no step that asks for abuse cases when a script contains another process.
5. The plan skill gives such a cause for no unit, so only the P3 review looks for it.

**Gap:** the plan skill has no rule that lists abuse cases for a contained process.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Drop git location variables, write new plain result files, and score plain new run folders only | done | step 1 | `src/ravintio-zero/scripts/eval-run.mjs` | `test-0000734-req-001-eval-own-run.sh` | e93b5352 |
| preventive | Add a plan rule that lists the abuse cases of a contained process | filed | plan skill | `plan/backlog/` | the plan consistency check | 0000765 |
| detective | none, because the P3 security review already found both gaps before any release | none | none | none | none | none |
