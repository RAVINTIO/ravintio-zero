---
title: "Discovery - 0000742-plan-batch-guard-pin-rules"
summary: "Raw discovery-pass findings: what the orchestrator knew before coaching began."
---
# Discovery - 0000742-plan-batch-guard-pin-rules

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` beside `src/` |
| Git pre-flight | Branch `feat/0000742-plan-batch-guard-pin-rules`, cut by the driver from the initiative branch |
| Skills inbox | empty |
| Track | light |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.194.0`
- Prior features (`plan/_archive/`): 0000741 added three Test impact causes. 0000644 added the `plan-latest-version` gate rule.
- Constraining ADRs (unless superseded): ADR-0372 lets `## Component Paths` name a root file.
- Component / data-ownership map (`docs/`): `ravintio-zero` owns the plan skill, the templates, and the pack tests.
- Repo instructions (`ravintio-overrides/instructions/`): local git permissions, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.
- Size caps: all `SKILL.md` files hold 1715 lines, and the lowest total cap is 1720.
- Criteria limit: `consistency-check.mjs` allows three acceptance criteria for each requirement.
- Version policy: `library-standards/_version-policy.md` already requires the latest release and bars an older major.
