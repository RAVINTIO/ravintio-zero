---
title: "Design - 0000901-suite-fixes"
summary: "Confirmed design for initiative 0000876 step 25."
---
# Design - 0000901-suite-fixes

## Feature
- Problem: several pack suites fail in a step worktree or pass with nothing to check.
- Adoption mode: standard-iterative
- Feature ID: 0000901-suite-fixes
- Discovery: see `plan/current/discovery.md`
- Version bump: minor, planned as 0.229.0. The merge queue sets the released version.

## Product Layer
- User stories: the six rows of `## Features` in `plan/current/feature-brief.md`
- Acceptance criteria confirmed: 6
- Constraints: no hook or guard changes. The scan stays within 25 lines.
- Integrations: none

## Architecture Layer
- Latency target: the full suite finishes within the CI duration threshold
- Availability target: not applicable
- Scalability target: not applicable
- Security: no change to any guard. No credentials.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Bash and Node suites, GitHub Actions, build target local
- Lint and format: none
- Components: `ravintio-zero`, the pipeline pack
- Data ownership: not applicable
- Deployment: none
- API versioning: not applicable

## Approach

| Entry | Change |
|-------|--------|
| 0000760, 0000767 | The rename suite adds `--exclude-dir=.t` to its search |
| 0000761 | The handoff suite exports `RAVINTIO_TEMP_PATH_LIMIT`, defaulting to 4096 |
| 0000663 | Each depth-based repo path uses `git rev-parse --show-toplevel`. A new suite guards the form. |
| 0000666 | `helpers/assert.sh` holds the scan cap. A new suite fails on a literal cap. |
| 0000875 | If the default base sits under a system temp folder, the suite uses a `mkdtemp` folder under the home folder. It removes that folder at exit. |
| 0000797 | Add two sentences to an existing scan line, with no new line |

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/

## Scope
- In: the changes in `## Approach`, mirrored in both pack trees
- Out: hooks, guards, and the skill line cap literal
- Deferred: nothing

## Assumptions
- Every suite runs inside a git checkout - impact if wrong: the repo root lookup fails and the suite fails.

## Risks
- A repaired repo root makes a `src/` suite check real files and fail. Likelihood medium, impact low.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 to REQ-006 | ravintio-implement | each change lands with a suite |

## Repo Instructions
- `custom-001-local-git-only.md`: git permissions, no commit to `main`, no merge into `main`
- `custom-002-prefer-subagent-decomposition.md`: split independent work into subagents
- `custom-004-ship-push-and-raise-pr.md`: push and raise the PR at ship, never merge into `main`
- `custom-006-standing-setup-refresh-approval.md`: standing approval for one exact setup command

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 16 Dec 2026 (UTC)
