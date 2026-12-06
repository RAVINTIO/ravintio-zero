---
title: "Discovery - 0000750-ship-fails-weakened-manifest"
summary: "Raw discovery-pass findings for step 17 of initiative 0000733."
---
# Discovery - 0000750-ship-fails-weakened-manifest

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` and `docs/about.md` exist |
| Git pre-flight | initiative step on `feat/0000750-ship-fails-weakened-manifest`, cut by the driver at `dfa13bbf` |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.201.0`
- Prior features (`plan/_archive/`): `0000644-governed-living-docs` (2026-12-04) built the manifests and `docs-check.mjs`. `0000747-ship-order-and-suite-reuse` (2026-12-05) moved the ADR index rows before the ship docs check.
- Constraining ADRs (unless superseded): ADR-0378 (doc manifests and the docs check), ADR-0379 (docs write rule inside `gate-write`), ADR-0380 (ship checks doc updates and append-only ADRs)
- Component / data-ownership map (`docs/`): one component, `ravintio-zero`. It owns `scripts/docs-check.mjs`, `hooks/enforcement/docs-rules.mjs`, and the ship skill.
- Finding: `docs-check.mjs ship` reads manifests from the working tree. It compares no manifest with the merge base.
- Finding: the pack source is `src/ravintio-zero/`, and `ravintio-zero/` is its installed mirror.
