---
title: "Discovery - 0000616-queue-resolves-living-docs"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000616-queue-resolves-living-docs

> Raw findings only. Decisions belong in `design.md`.

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `source in src/ beside plan/_archive/` |
| Git pre-flight | `feat/0000616-queue-resolves-living-docs, cut by the driver from the initiative branch` |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.162.0`
- Prior features (`plan/_archive/`): step 2 of this initiative, 0000615, merged as 0.162.0.
- Constraining ADRs: 0000456 ADR-0302 (shared-file resolver), 0000481 ADR-0313 (regenerate after merge), 0000485 ADR-0312 (renumber colliding ids).
- Component map: one pack component, `ravintio-zero`, mirrored in `src/ravintio-zero/` and `ravintio-zero/`.
- Finding: `shared-files.mjs` already resolves `docs/decisions-index.md` and `docs/architecture-overview.md`. It skips `docs/component-registry.md` and `docs/dependency-graph.md`. Both carry a `Last updated:` line.
- Finding: `renumberCollisions` in `id-collisions.mjs` already renumbers a clashing ADR id (0000485).
- Queue items for step 3: none.
