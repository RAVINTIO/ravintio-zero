# Design - 0000880-closing-push-waits-for-the-pipeline-run

## Feature
- Problem: The closing push, the merge queue, and the driver can pass on a partial check list or stop on a stale shared file.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `src/` holds source)
- Feature ID: 0000880-closing-push-waits-for-the-pipeline-run
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a step, I merge the base and rebuild shared files first, so that the backlog index is never stale.
  - US-002: As a step, I read exit 2 of the wait in I-D Advance, so that a conflict gets a merge and a push.
  - US-003: As the queue and the driver, we wait for the pipeline run, so that a partial check list cannot pass.
- Acceptance criteria confirmed: 5
- Constraints: item 7 keeps "push nothing" after a failed check. No guard widens. `pipeline-wait.mjs` stays as it is.
- Integrations: `gh run list`, `gh pr view`, and `gh pr checks`, as the scripts use them today.

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: scripts give every git and gh argument as an array and never to a shell. The scripts read no credential.
- Data privacy: no regulated data
- Observability: standard defaults. The queue and driver print one stop line for each failed wait.
- Cost boundary: not constrained

## Engineering Layer
- Stack: bash tests, Node scripts (ESM), Markdown standards and skills. CI is GitHub Actions. Build target: ci-only.
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs` runs in the commit hook. No other formatter.
- Components: `ravintio-zero` (standards, ship skill, `merge-queue.mjs`, `initiative-run.mjs`)
- Data ownership: none. The step writes no data store.
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: closing push refresh in item 6, conflict exit in rule `rm-advance-pipeline-wait`, `pipeline-wait.mjs` calls from `merge-queue.mjs` and `initiative-run.mjs`, tests, docs.
- Out: any push after a failed check. Any edit of `pipeline-wait.mjs`.
- Deferred: a repair for a base merge that lands after the closing push. The step still stops for the coordinator.

## Assumptions
- `pipeline-wait.mjs` can run from the queue worktree and from the driver root - impact if wrong: the call needs a `--sha` or a working folder argument.
- The driver check can run a wait of up to an hour - impact if wrong: the driver needs a shorter limit through `PIPELINE_WAIT_SECONDS`.

## Risks
- The driver blocks while it waits (medium likelihood, medium impact). The wait applies to one PR in the resume path only.
- A test pins item 7 text (low likelihood, low impact). The step updates the pin.

## Dependencies
- Upstream: 0000748 and 0000840 built `pipeline-wait.mjs`.
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - closing push refresh | ravintio-implement | Standards text with a pin test |
| REQ-002 - conflict exit in the rule | ravintio-implement | Standards text with a pin test |
| REQ-003 - queue waits for the run | ravintio-implement | Script change with a stub `gh` test |
| REQ-004 - driver waits for the run | ravintio-implement | Script change with a stub `gh` test |

## Repo Instructions
- custom-001 local git only, custom-002 prefer subagent decomposition, custom-004 ship pushes and raises the PR, custom-006 standing setup refresh approval. The files sit in `ravintio-overrides/instructions/`.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 13 Dec 2026 @ 03:52 AM local
