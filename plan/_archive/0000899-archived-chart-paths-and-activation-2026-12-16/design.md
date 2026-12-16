# Design - 0000899-archived-chart-paths-and-activation

## Feature
- Problem: Pack features point at the active chart and old logs after delivery moves them.
- Adoption mode: standard-iterative
- Feature ID: 0000899-archived-chart-paths-and-activation
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a coordinator, I get a failed PR check for a link to the active chart, so that no link goes stale
  - US-002: As a coordinator, I run the retrospective check after archive, so that it lists the steps
  - US-003: As a coordinator, I activate an initiative, so that no old stop shows
- Acceptance criteria confirmed: 5
- Constraints: no guard gets wider, and the skill line cap does not rise
- Integrations: none

## Architecture Layer
- Latency target: not applicable, local scripts
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth. The new scripts refuse symlinked paths and treat file text as data.
- Data privacy: no regulated data
- Observability: each script prints one line for each result
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node scripts, Bash suites, and a GitHub Actions workflow
- Lint and format: none
- Components: ravintio-zero, the pack
- Data ownership: ravintio-zero -> pack scripts, standards, and the workflow
- Deployment: files in the repo
- API versioning: not applicable
- Chart link check: a new `chart-link-check.mjs --base {ref}` fails on an added `plan/current-initiative` line under `src/{component}/docs/`. Both workflow files run it. The pack source under `src/ravintio-zero/` names the path in code, so the check reads only `docs/` folders.
- Citation rule: `database-standards.md` tells a proposal to cite `plan/_archive/{id}-{slug}-initiative-{date}/initiative.md`.
- Retrospective check: with no flag and no active chart, it reads the newest archived chart with `status: delivered`.
- Activation: it moves old files in `plan/.initiative-logs/` to a subfolder named after the newest archived initiative. It moves nothing while the driver lock exists.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- .github/workflows/
- docs/

## Scope
- In: entries 0000835, 0000870, and 0000795
- Out: entry 0000707, already fixed by commit `3b452aa3`. Running CI gates at activation, filed as entry 0000925.
- Deferred: nothing

## Assumptions
- Component docs never need to name the active chart - impact if wrong: a PR fails and its author rewords the line

## Risks
- A test pins edited standards text. Likelihood medium, impact low.

## Dependencies
- Upstream: none
- Downstream: repos that install the pack
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 to REQ-003 | ravintio-implement | script changes with suites |

## Repo Instructions
Files in `ravintio-overrides/instructions/`: git permissions and commit rules, subagent decomposition, ship push and pull request rules, and the standing setup refresh approval.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 15 Dec 2026 @ 10:38 PM UTC
