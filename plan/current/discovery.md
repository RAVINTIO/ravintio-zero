---
title: "Discovery - 0000646-how-zero-works"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000646-how-zero-works

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds prior runs |
| Git pre-flight | branch `feat/0000646-how-zero-works`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.188.0`. The step plans a minor bump.
- Prior feature: 0000644 governed living docs (ADR-0378, ADR-0380). It added `docs/manifest/` and `docs-check.mjs`.
- Constraining ADRs: ADR-0378 and ADR-0380.
- Map: one component, `ravintio-zero`. Its source is `src/ravintio-zero/` and the install is `ravintio-zero/`.
- `docs-check.mjs` limits a numbered list item to 20 words for each sentence. It fails passive voice, history markers, and change words.
- `docs-check.mjs` does not fail the word "now". Entry 0000647 asks the new test to fail it.
- Queue items for step 32: none.
- Repo instructions: four files in `ravintio-overrides/instructions/`.
