---
title: "Discovery - 0000615-queue-refuses-unarchived-plan"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000615-queue-refuses-unarchived-plan

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside source in `src/` |
| Git pre-flight | `feat/0000615-queue-refuses-unarchived-plan`, cut by the driver from the initiative branch. Initiative 0000613, step 2. |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.152.0`. The step bump is minor, so the plan version is `0.153.0`.
- Prior features: `0000546` (queue restores written files), `0000485` (queue renumbers colliding ids), `0000456` (queue resolves shared files).
- Constraining ADRs: `0302`, `0312`, `0313`, and `0347` shape the queue steps after the base merge. None blocks a check before the merge.
- Component map: one component, `ravintio-zero`. The pack lives in `src/ravintio-zero/` and mirrors to `ravintio-zero/`.
- Source: `ravintio-zero/scripts/merge-queue.mjs` `cmdRun` reads the PR with `gh pr view` and checks the title against the chart. It then fetches the base and head and checks the head out before `mergeAndRelease`. No step reads the tree of the head. A step PR that still holds `plan/current/` reaches the squash.
- Incident: on 2026-11-27 the queue merged PR #254 for step 36 of initiative 0000544 with `plan/current/` still on the branch. Step 37 then conflicted, and the coordinator archived the folder by hand in PR #257.
- Archive layout: `plan/_archive/{feature-id}-{date}/` holds `build-report.md` in each run folder.
- Tests: `ravintio-zero/tests/test-0000378-req-002-003-merge-queue.sh` holds the queue fixtures. A new test goes in both test trees.
- Backlog entry: `0000607`, folded into the brief and deleted with the index regenerated.
- Queue: `plan/.initiative-queue/` holds no item that names step 2.
