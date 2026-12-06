---
title: "Discovery - 0000737-driver-live-stops-and-resumes"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000737-driver-live-stops-and-resumes

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | The driver cut `feat/0000737-driver-live-stops-and-resumes` from `09b69a00`, the initiative tip |
| Skills inbox | empty |
| Track | full |

## Mode Findings

### Standard Iterative

- Current version (`product.yml`): `0.194.0`
- Prior features (`plan/_archive/`): steps 1, 2, 3, 5, and 8 of initiative 0000733
- Constraining ADRs (unless superseded): ADR-0324 (dead lock), ADR-0362 (queue a green archived PR), ADR-0368 (approval to a stopped step)
- Component / data-ownership map (`docs/`): one component, `ravintio-zero`, with source in `src/ravintio-zero/` and a mirror in `ravintio-zero/`
- `initiative-run.mjs` reads the build log only after a session ends. A line that the step removes before then leaves no stop.
- The serial path and the concurrent path each count resumes in their own loop, with a cap of 2.
- A session that ends after a `Resolved:` line counts against that cap.
- Repo instructions: four files in `ravintio-overrides/instructions/`
