---
title: "Discovery - 0000741-new-plan-scan-causes"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000741-new-plan-scan-causes

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | Branch `feat/0000741-new-plan-scan-causes`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.189.0`
- Prior features (`plan/_archive/`): the Test impact scan gained one cause in each of 0000562 to 0000571, 0000577, 0000620, 0000627, and 0000628.
- Constraining ADRs (unless superseded): ADR-0372 lets `## Component Paths` name a root file.
- Component / data-ownership map (`docs/`): `ravintio-zero` owns the plan skill, its references, and the pack tests.
- Repo instructions (`ravintio-overrides/instructions/`): local git permissions, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.
- Scan size: the Test impact scan holds 22 non-blank lines, and ten suites cap it at 22.
