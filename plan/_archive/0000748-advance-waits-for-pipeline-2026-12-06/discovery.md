---
title: "Discovery - 0000748-advance-waits-for-pipeline"
summary: "Raw discovery-pass findings for initiative 0000733 step 15."
---
# Discovery - 0000748-advance-waits-for-pipeline

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` and `docs/about.md` exist |
| Git pre-flight | `feat/0000748-advance-waits-for-pipeline`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.201.0`
- Prior features (`plan/_archive/`): 0000743 to 0000747, steps of initiative 0000733, 2026-12-05
- Constraining ADRs (unless superseded): ADR-0298 (archive after CI), ADR-0302 (shared files), ADR-0311 (conflicting PR), ADR-0312 (colliding ids)
- Component / data-ownership map (`docs/`): one component, `ravintio-zero`

## Findings for this step

- `gh pr checks --watch` can exit 0 while the `RAVINTIO Strict Pipeline` run lists no job yet (entry 0000690).
- `initiative-activate.mjs` waits for one check, then watches. The activation PR targets `initiative/**`, so it runs the pipeline.
- `id-collisions.mjs` exports `renumberCollisions` and reads no command line. A direct run exits 0 and changes nothing (entry 0000763).
- Rule `advance-index-rebuild` orders an index rebuild after a manual base merge. No rule covers a conflict in `plan/backlog/index.md`.
- `merge-queue.mjs title` reads the chart title. `initiative-queue.mjs check` reads only the `Step` and `Destination` lines.
- The merge queue and the driver's `driver-queue-green-archived` check also accept a partial check list. Both sit outside this step's entries.
