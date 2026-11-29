# Design - 0000634-fast-baseline-command

## Feature
- Problem: A repo with a large pack suite spends hours on the P0 baseline and the P2 and P3 full suite runs.
- Adoption mode: standard-iterative
- Feature ID: 0000634-fast-baseline-command
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a maintainer, I name the baseline command in `product.yml`, so that a step's baseline and full suite end in under 5 minutes.
- Acceptance criteria confirmed: 4
- Constraints: the key is optional, and a repo without it keeps today's behaviour.
- Integrations: none

## Architecture Layer
- Latency target: the script prints in under 1 second.
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: the script only prints the string. The agent runs it, as it runs any repo test command. No credentials.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js scripts, bash test suites, Markdown skills
- Components: `ravintio-zero` has the new script `baseline-command.mjs`, the edited skills and standards, and the product template.
- Data ownership: `product.yml` belongs to the `ravintio-zero` component.
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- plan/
- docs/

## Scope
- In: the `baselineCommand` key and `baseline-command.mjs`.
- In: text in P0 start actions, the implement skill, the validate skill, and the testing standard.
- In: the product template and a test in both trees.
- Out: a fast command for this repo. The pack suite stays its own baseline.
- Deferred: nothing deferred.

## Assumptions
- A consumer names one shell command - impact if wrong: a repo with several commands joins them with `&&`.

## Risks
- A named command skips checks that the pack suite ran - likelihood low, impact medium. The maintainer owns the choice and the key is optional.

## Dependencies
- Upstream: none
- Downstream: step 22 edits the same P0 text.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - script | ravintio-implement | script with a test |
| REQ-002 - phase text | ravintio-implement | skill and standard text with a test |

## Repo Instructions
Git Permissions, Commit Granularly, and the ship push rule from `ravintio-overrides/instructions/`.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 29 Nov 2026 @ 10:44 PM CET
