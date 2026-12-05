---
title: "Postmortem: 2026-12-05 - The base counter read trusted repo content"
summary: "The first version of the base read let tracked repo content supply git config. The P3 security review caught it before merge."
status: "closed"
---
# Postmortem: 2026-12-05 - The base counter read trusted repo content

**Trigger:** P2 self-correction
**Feature:** 0000738-reserve-ids-against-base
**Date:** 2026-12-05

## Summary

The first version of the base read could run a command from a freshly cloned repository. The P3 security review found it, and no merged code held it.

## Timeline

| Time | Event | Evidence |
|------|-------|----------|
| 2026-12-05T01:17Z | The plan listed the branch name and counter as untrusted input | `plan/current/requirements/req-001-base-counter.md`, commit 45a7a3b0 |
| 2026-12-05T01:19Z | The script gained a git network read | commit bab8c50f |
| 2026-12-05T02:29Z | The security review reported the High fault | build log line "P3 self-correct cycle 1" |
| 2026-12-05T02:33Z | A failing test reproduced it, and the guard fixed it | commit 2a8ed4b8 |

First missed chance to catch it: the P1 risk register, which named no risk from the repo's git config.

## 5 whys

1. The base read could run a command that a repository's content chose.
2. Git ran from a root that a tracked folder could define.
3. The requirements named no repo content as input to git itself.
4. The tests covered hostile values, but no hostile repository layout.
5. The plan scan has no cause for git commands in a folder that a caller names.

**Gap:** the plan scan never asks whose git config a new git call reads.

## Actions

| Type | Action | Status | Owner | Lives in | Verified by | Ref |
|------|--------|--------|-------|----------|-------------|-----|
| corrective | Guard the base read against repo content | done | ravintio-zero | `ravintio-zero/scripts/reserve-id.mjs` | `test-0000738-req-001-002-reserve-above-base.sh` | 2a8ed4b8 |
| preventive | Add a plan scan cause for git run in a caller's repo | filed | ravintio-plan | `ravintio-zero/skills/ravintio-plan/references/test-impact-causes.md` | plan review | 0000762 |
| detective | none, because the fresh-context security review in P3 detected the fault before merge | none | ravintio-validate-and-accept | `ravintio-zero/skills/ravintio-validate-and-accept/SKILL.md` | P3 security report | none |
