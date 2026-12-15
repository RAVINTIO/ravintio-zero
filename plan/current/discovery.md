---
title: "Discovery - 0000899-archived-chart-paths-and-activation"
summary: "Raw discovery findings for initiative 0000876 step 23."
---
# Discovery - 0000899-archived-chart-paths-and-activation

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | standard-iterative |
| Detection signal | source in `src/` beside `plan/_archive/` |
| Git pre-flight | on `feat/0000899-archived-chart-paths-and-activation`, cut by the driver |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.226.0`
- Prior features: initiative 0000876 steps 1, 4, 7 to 14, and 18 to 22 merged
- Constraining ADRs: ADR-0392 (activation waits for the pipeline run), ADR-0385 (read-only status view)
- Component map: one component, `ravintio-zero`, with its source in `src/ravintio-zero/`

## Backlog findings

- 0000835: no file under `src/*/docs/` names `plan/current-initiative` today. No migration proposal template exists.
- 0000870: `initiative-retro-check.mjs` reads only `plan/current-initiative/initiative.md` by default.
- 0000795: `initiative-activate.mjs` does not touch `plan/.initiative-logs/`.
- 0000707: commit `3b452aa3` (feature 0000659) already makes activation wait for a first check.
