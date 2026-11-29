# Design - 0000616-queue-resolves-living-docs

## Feature
- Problem: The merge queue stops on a conflict in `docs/component-registry.md`, `docs/dependency-graph.md`, and component docs, because its resolver covers only two living docs.
- Adoption mode: standard-iterative
- Feature ID: 0000616-queue-resolves-living-docs
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As the coordinator, I want the queue to resolve conflicts in every living doc, so that a parallel step merges unaided.
- Acceptance criteria confirmed: 3
  - AC-1: Two fixture branches add rows to one table in `docs/component-registry.md`. The queue merge keeps both sets of rows. It also keeps the PR's `Last updated:` line.
  - AC-2: The same holds for `docs/dependency-graph.md` and for a component doc at `src/{id}/docs/*.md`.
  - AC-3: A conflict hunk that is not a `Last updated:` line or added table rows still stops the queue, and the merge aborts.
- Constraints: ADR renumbering on an id clash already ships (0000485), so this step changes no id logic. Pack edits mirror to both trees.
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth. The resolver reads file text as data and calls git with argument arrays. It acts only on allowlisted paths.
- Data privacy: no regulated data
- Observability: the queue prints a `resolved:` line for each file it resolves
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js scripts (ESM), bash tests, no new package
- Components: `ravintio-zero` pack, with `shared-files.mjs` as the resolver
- Data ownership: the pack owns `shared-files.mjs` and its tests. Consumer docs stay owned by their components.
- Deployment: pack files in `src/ravintio-zero/` mirrored to `ravintio-zero/`
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: Extend the shared-file allowlist in `shared-files.mjs` with `docs/component-registry.md`, `docs/dependency-graph.md`, and component docs under `src/*/docs/*.md`. Add a test in both test trees. Update docs that state the allowlist.
- Out: ADR renumbering (done in 0000485). Resolving any hunk that is not a `Last updated:` line or added table rows. Any hook change.
- Deferred: Nothing deferred.

## Assumptions
- A component doc's conflicts are `Last updated:` lines or added rows, as in the consumer report - impact if wrong: the queue stops as it does today.
- The `src/*/docs/*.md` pattern matches only one folder level - impact if wrong: a deeper doc still stops the queue.

## Risks
- A broader allowlist resolves a conflict that needed a human. Likelihood low, impact medium. The hunk rule only accepts `Last updated:` lines and added rows, and any other hunk aborts the merge.

## Dependencies
- Upstream: `shared-files.mjs`, `merge-queue.mjs`, `git merge-file`
- Downstream: the initiative driver, which runs the queue
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - queue resolves registry and graph docs | ravintio-implement | One allowlist change with a fixture test |
| REQ-002 - queue resolves component docs | ravintio-implement | Pattern match added to the same function |

## Repo Instructions
Four override files apply:
- Local git only.
- Prefer subagent decomposition.
- Ship pushes and raises the PR, and never merges to `main`.
- A standing approval for `ravintio-zero/setup.sh claude-code --strict-orchestrator`.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 29 Nov 2026 @ 08:20 PM local
