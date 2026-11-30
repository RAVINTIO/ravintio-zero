---
title: "Discovery - 0000659-activate-waits-for-first-check"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000659-activate-waits-for-first-check

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds 207 prior runs, and `src/` holds source |
| Git pre-flight | `feat/0000659-activate-waits-for-first-check`, cut by the driver from the initiative branch |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.176.0`
- Prior features (`plan/_archive/`): latest is 0000653-rule-7-done-field-order (2026-11-30). 0000619 made `initiative-activate.mjs` accept an early branch.
- Constraining ADRs: none that bar a check wait. Latest ADR is 0366.
- Component map: one component, `ravintio-zero`. The pack lives in `src/ravintio-zero/` and mirrors to `ravintio-zero/`.

## Step inputs

- Backlog entry: 0000652, activate waits for the first CI check.
- Decision rows naming step 36: none.
- Queue items naming step 36: none.
- Baseline: started in the background on the base commit. The agent records the result before P3.
- Repo instructions: four files in `ravintio-overrides/instructions/` (local git only, subagent decomposition, ship push and PR, setup refresh approval).
