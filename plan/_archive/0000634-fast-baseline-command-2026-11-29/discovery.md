---
title: "Discovery - 0000634-fast-baseline-command"
summary: "Raw discovery-pass findings for initiative step 21."
---
# Discovery - 0000634-fast-baseline-command

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs and `docs/about.md` holds version 0.171.0 |
| Git pre-flight | Branch `feat/0000634-fast-baseline-command`, cut by the driver from the initiative branch. Initiative step, so no main check. |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.171.0`
- Prior features (`plan/_archive/`): latest is 0000633-monitor-expiry-rearm (2026-11-29), the step 20 run.
- Constraining ADRs: ADR-0363 and ADR-0364 are the latest. None constrains a baseline command.
- Component map: one component, `ravintio-zero`. The pack keeps two identical trees, `src/ravintio-zero/` and `ravintio-zero/`.
- Backlog entry: 0000603, a fast baseline command for step runs. Step 21 of initiative 0000613.
- Decisions rows for step 21: 8 rows listed by `decision-rows.mjs`. None changes this step's scope.
- Queue: `plan/.initiative-queue/` does not exist. No queue item names step 21.
- Repo instructions: Git Permissions, Commit Granularly, and the ship push rule.
- Baseline: the pack suite started on the base commit at 2026-11-29T22:43:07Z in a clean clone.
