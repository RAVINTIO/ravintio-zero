# Design - 0000637-empty-input-criterion

## Feature
- Problem: The requirement template never asks for an acceptance criterion on the empty input of a list output.
- Adoption mode: standard-iterative
- Feature ID: 0000637-empty-input-criterion
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a requirement author, I see a prompt for the empty-input case, so that each list output gets a criterion for it
- Acceptance criteria confirmed: 1
- Constraints: Pack edits go to `src/ravintio-zero/` and mirror to `ravintio-zero/`.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: none
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: bash tests, Markdown template
- Components: ravintio-zero, the component pack
- Data ownership: ravintio-zero owns the template
- Deployment: none
- API versioning: not applicable

## Component Paths
- plan/
- docs/
- .t/
- src/ravintio-zero/templates/
- src/ravintio-zero/tests/
- ravintio-zero/templates/
- ravintio-zero/tests/
- src/ravintio-zero/component.yml
- ravintio-zero/component.yml

## Scope
- In: one prompt line in the requirement template, one test, mirrored in both trees
- Out: plan skill text, other templates, hooks
- Deferred: none

## Assumptions
- Track is light and the chart accepts it. Impact if wrong: the run misses the Scope Lock Challenge.
- Existing template tests do not pin the lines near the prompt. Impact if wrong: a pin update with a `Rework:` line.

## Risks
- A template test pins text the step edits. Likelihood low, impact low.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - empty-input-prompt | ravintio-implement | One template line with one test |

## Repo Instructions
Git permissions, commit cadence, decomposition, ship push and PR, and the standing setup-refresh approval, from `ravintio-overrides/instructions/`.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 10:43 p.m. GMT
