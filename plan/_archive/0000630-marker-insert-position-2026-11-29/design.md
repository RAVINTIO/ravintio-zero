# Design - 0000630-marker-insert-position

## Feature
- Problem: `build-log-mark.mjs` writes marker lines below the `---` divider that precedes `## Summary`, outside the newest phase block.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000630-marker-insert-position
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a step session, I append a marker with `build-log-mark.mjs`, so that the line stays inside the newest phase block.
- Acceptance criteria confirmed: 3
- Constraints: Pack edits go in `src/ravintio-zero/` and mirror to `ravintio-zero/`. A new test goes in both test trees.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: the script keeps its symlink refusal and its exit 2 refusals
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node script, bash tests, no database, GitHub Actions CI, Build target: local
- Components: `ravintio-zero` (component pack) holds the script and its tests
- Data ownership: `ravintio-zero` owns `build-log-mark.mjs`. The build log holds run state.
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- plan/
- docs/

## Scope
- In: insert each marker above the divider that precedes `## Summary`. One new test. Docs and manifest text that name the old position.
- Out: `build-log-check.mjs` changes. A log with no `## Summary` heading keeps the append-at-end rule.
- Deferred: none

## Assumptions
- A `---` line sits directly before `## Summary`, with blank lines allowed between. Impact if wrong: the line lands above `## Summary` as it does now.

## Risks
- A test pins the old position - low likelihood, low impact. Update the pin in the same step and log a `Pin update:` line.

## Dependencies
- Upstream: step 16 (merged)
- Downstream: step 33
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - marker lands above the divider | ravintio-implement | One script change with one test |

## Repo Instructions
None

## Scope Lock
- Scope Lock (happy path): a RED, GREEN, or Done line lands above the divider that precedes `## Summary`, inside the newest phase block. [source: draft-accepted (initiative)]
- Scope Lock (first-run path): a fresh log from the template has the divider before `## Summary`, and the first marker lands above it. [source: draft-accepted (initiative)]
- Scope Lock (error path): a log with no divider gets the line before `## Summary`. A log with no heading gets it at the end. [source: draft-accepted (initiative)]
- Scope Lock (cross-session continuity): the script reads and writes the log in one call, so an interruption leaves the log whole or unchanged. [source: draft-accepted (initiative)]
Scope Lock complete. All four scenario paths captured.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 29 Nov 2026 @ 09:53 PM CET
