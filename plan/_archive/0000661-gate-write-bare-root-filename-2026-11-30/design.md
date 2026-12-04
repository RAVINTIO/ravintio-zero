# Design - 0000661-gate-write-bare-root-filename

## Feature
- Problem: `gate-write` drops a design path with no slash and misreads a path after a `cd`, so it blocks valid writes.
- Adoption mode: standard-iterative (signal: `plan/_archive/` and `src/` both present)
- Feature ID: 0000661-gate-write-bare-root-filename
- Track: light
- Version: 0.182.0 (minor bump from 0.181.0)
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a step agent, I list `product.yml` in the design, so that the hook allows a write to it.
  - US-002: As a step agent, I run `cd plan/current && cat > story-map.md`, so that the hook checks the real path.
- Acceptance criteria confirmed: 5
- Constraints: the hook allows only paths the design lists. It exits 0 on an unexpected error.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: the human approved the widening in initiative 0000613 on 2026-11-29. A bare entry matches only the file at the repo root.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: JavaScript (Node ES modules), shell test wrappers, GitHub Actions CI, build target local
- Components: pack hook `gate-write.mjs`, which blocks a write the design does not cover
- Data ownership: none
- Deployment: pack files copied by setup
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: accept a bare design entry as a repo-root file. Resolve a target after a `cd` in the same command. Tests and doc updates.
- Out: the sentinel and artifact in one command (entries 0000587 and 0000588). The always-permitted list.
- Deferred: nothing deferred

## Assumptions
- A `cd` with a plain word argument sets the folder for later commands - impact if wrong: a target resolves to the wrong folder.
- A `cd` inside a subshell is rare - impact if wrong: the hook reads a later target against the changed folder.

## Risks
- A bare entry matches too widely - likelihood low, impact medium. The match is exact on the root path and tests pin it.
- A cd parse error blocks a valid write - likelihood low, impact low. An unknown argument leaves targets unchecked.

## Dependencies
- Upstream: none
- Downstream: consumer repos that take the pack
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 root file entry | ravintio-implement | Hook change with a test |
| REQ-002 path after cd | ravintio-implement | Hook change with a test |

## Repo Instructions
Four files in `ravintio-overrides/instructions/`: `custom-001-local-git-only.md`, `custom-002-prefer-subagent-decomposition.md`, `custom-004-ship-push-and-raise-pr.md`, and `custom-006-standing-setup-refresh-approval.md`.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 30 Nov 2026 @ 04:34 AM local
