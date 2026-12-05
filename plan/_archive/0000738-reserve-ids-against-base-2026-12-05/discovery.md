---
title: "Discovery - 0000738-reserve-ids-against-base"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000738-reserve-ids-against-base

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs beside source |
| Git pre-flight | `feat/0000738-reserve-ids-against-base`, cut by the driver from the initiative branch |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.189.0`, matching `product.yml`
- Prior features (`plan/_archive/`): 0000199 added `reserve-id.mjs`. 0000352 added the `initiative/*` commit refusal. 0000485 added `id-collisions.mjs`.
- Constraining ADRs (unless superseded): ADR-0312 renumbers ids that collide at the base merge. ADR-0381 requires a `docs/how-zero-works.md` update when `roadmap-standards.md` changes.
- Component / data-ownership map: `ravintio-zero` owns both counters, `plan/backlog/.next-id` and `docs/adr/.next-id`.

## Source findings

- `ravintio-zero/scripts/reserve-id.mjs` reads the counter file in its own tree only.
- A step worktree holds the counter value that its branch started with.
- Callers: the plan, postmortem, retrospective, and file-backlog skills, plus `initiative-add-step.mjs`.
- The file-backlog skill runs the script against another repo and must not change that repo's git state.
- `plan/current-initiative/initiative.md` names the initiative branch in its `**Branch:**` field.
