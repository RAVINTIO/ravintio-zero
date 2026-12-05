---
title: "Discovery - 0000739-status-warns-uncommitted-entries"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000739-status-warns-uncommitted-entries

> Created at the start of discovery (P0), before the first coaching question, in every adoption mode.
> Raw findings only. Decisions belong in `design.md`, the Q&A audit trail in `build-log.md`.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs beside source |
| Git pre-flight | `feat/0000739-status-warns-uncommitted-entries`, cut by the driver from the initiative branch |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.194.0`, matching `product.yml` and the initiative branch on `origin`
- Prior features (`plan/_archive/`): 0000450 added `initiative-status.mjs`. 0000738 made `reserve-id.mjs` read the base counter.
- Constraining ADRs (unless superseded): ADR-0314 makes the status view read-only. ADR-0312 renumbers ids that collide at a base merge. ADR-0383 reserves ids above the base counter. ADR-0381 requires a `docs/how-zero-works.md` update when `roadmap-standards.md` changes.
- Component / data-ownership map: `ravintio-zero` owns the status script and the counter `plan/backlog/.next-id`.

## Source findings

- `ravintio-zero/scripts/initiative-status.mjs` reads files only and runs no command.
- `console-read.mjs` imports `collect` and the path readers from the status script.
- Git must list the untracked folders and read the counter on the initiative branch.
- `ravintio-zero/scripts/id-collisions.mjs` renumbers committed entries at a merge. It can't see untracked entries.
- `ravintio-zero/tests/test-0000450-req-001-status-script.sh` runs the status script in folders that are not git repos.
