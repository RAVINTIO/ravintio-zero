# Design - 0000894-docs-pass-and-validate-order

## Feature
- Problem: A late docs edit or security fix makes the P2 full suite stale. The step then pays for a second run.
- Adoption mode: standard-iterative (signal: `src/` beside `plan/_archive/`)
- Feature ID: 0000894-docs-pass-and-validate-order
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a step agent, I run the docs pass before the P2 suite, so that P3 reuses that run.
  - US-002: As a step agent, I run `docs-check.mjs check` and the doc suites first, so that a doc edit never fails the full run.
  - US-003: As a step agent, I run the security review before the P3 suite, so that the suite runs on the final commit.
  - US-004: As a step agent, I rely on `suite-reuse.mjs` to refuse an untrusted run, so that P3 never reuses a stale run.
- Acceptance criteria confirmed: 6 (see `feature-brief.md`)
- Constraints: edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. Free skill lines before adding past the cap.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth. The reuse check refuses a run it cannot trust and never widens.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js scripts, bash suites, Markdown skills. Build target: local. CI: GitHub Actions.
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`, `node ravintio-zero/scripts/pack-facts.mjs --check`, `node ravintio-zero/scripts/sync-installed.mjs --check`
- Components: ravintio-zero, the pipeline pack
- Data ownership: ravintio-zero owns its skills, scripts, and suites
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: implement and validate skill text and references, `suite-reuse.mjs`, suites for each change
- Out: guard widening, prose check rules
- Deferred: nothing deferred

## Assumptions
- Skills have free lines under the 1720 cap - impact if wrong: move rule text to references first.

## Risks
- A skill edit breaks a suite that pins its text. Likelihood medium, impact low. The plan runs the pinning suites.
- The reuse check refuses a good run. Likelihood low, impact low. P3 then runs the suite once.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none. Initiative rows for steps 1-29 list none.

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| All | ravintio-implement | Skill text and script edits with suites |

## Repo Instructions
Local git only, subagent decomposition, ship push and raise the PR, standing setup refresh approval. See `ravintio-overrides/instructions/`.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 15 Dec 2026 @ 06:59 a.m. local
