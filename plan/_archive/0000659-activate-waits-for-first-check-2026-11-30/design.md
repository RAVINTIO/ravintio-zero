# Design - 0000659-activate-waits-for-first-check

## Feature
- Problem: `initiative-activate.mjs` watches checks at once after it opens the activation PR. If no check has registered, the watch returns early and the script merges and reports `Complete`. A coordinator then sees a silent merge after a CI start failure.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `src/` holds source)
- Feature ID: 0000659-activate-waits-for-first-check
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: light (the chart accepts the track)
- Version: 0.176.0 to 0.177.0 (minor, the queue sets it at merge)
- Decisions: none name step 36

## Product Layer
- User stories:
  - US-001: As a coordinator, I wait for the PR to show a check, so that a CI start failure never ends in a silent merge.
  - US-002: As a coordinator, I read a `Blocked:` line when no check appears in time, so that I see the cause and nothing merges.
- Acceptance criteria confirmed: 4
- Constraints: the script runs only `git` and `gh`, never forces a push, and merges only into `initiative/*`.
- Integrations: `gh pr checks` (existing calls only)

## Architecture Layer
- Latency target: wait limit of 120 seconds by default, set by `RAVINTIO_ACTIVATE_CHECK_WAIT`, with a poll gap set by `RAVINTIO_ACTIVATE_CHECK_POLL`
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth change, no credentials, no regulated data
- Data privacy: no regulated data
- Observability: one `I-B Activate:` line for the wait and one for the block
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js ES modules and Bash tests, no new package
- Components: `ravintio-zero` (one component). The activate script gains a wait step before `gh pr checks --watch`.
- Data ownership: no data
- Deployment: pack files in `src/ravintio-zero/`, mirrored to `ravintio-zero/`
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: wait for the first check with a time limit, a `Blocked:` line and no merge when none appears, tests in both trees, docs.
- Out: any change to the driver or the merge queue watch.
- Deferred: name a GitHub Actions billing failure in messages (filed as backlog entry 0000689, blocks nothing).

## Assumptions
- `gh pr checks` exits non-zero or lists nothing while no check exists - impact if wrong: the wait ends at once. The script then behaves as it does today.
- A test can fake `gh` with a script on `PATH` - impact if wrong: the test needs another seam.

## Risks
- A slow CI start passes the default limit. Likelihood low, impact low. The variable raises the limit and a rerun resumes at the PR step.
- Pack trees drift. Likelihood low, impact medium. The mirror diff runs in the suite.

## Dependencies
- Upstream: step 6 (merged), which made activation accept an early initiative branch.
- Downstream: none.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - wait for the first check | ravintio-implement | script change with a test |
| REQ-002 - block when no check appears | ravintio-implement | script change with a test |
| REQ-003 - docs for the wait | ravintio-implement | docs unit |

## Repo Instructions
- custom-001 local git only, custom-002 prefer subagent decomposition, custom-004 ship pushes and raises the PR, custom-006 standing setup refresh approval. None change this step.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 30 Nov 2026 @ 02:06 AM local (2026-11-30T02:06:30Z)
