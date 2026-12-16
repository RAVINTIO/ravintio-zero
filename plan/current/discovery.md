---
title: "Discovery - 0000904-codex-setup-in-a-fresh-project"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000904-codex-setup-in-a-fresh-project

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs |
| Git pre-flight | `feat/0000904-codex-setup-in-a-fresh-project at ff015a3d, the initiative branch head` |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.231.0`
- Prior features: 0000903-eval-clone-isolation is the last merged step.
- Constraining ADRs: ADR-002 of 0000382 (setup installs only committed pack files).
- Component map: the one component is `ravintio-zero`. Its source is `src/ravintio-zero/`, and `ravintio-zero/` mirrors it.

## Findings for this step

- `setup.sh` and `setup.ps1` list every uncommitted file before the fix line.
- Setup writes `plan/feature-structure.md`, `plan/README.md`, and `src/README.md` from inline text.
- `install-lifecycle.mjs` compares whole skill trees, so an instruction block counts as a difference.
- `codex-setup-e2e.sh` makes two model calls in each run. The chart approves two calls in total.
- Initiative queue: no item names step 28.
