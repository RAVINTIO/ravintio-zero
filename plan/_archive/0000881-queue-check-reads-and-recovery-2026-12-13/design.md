# Design - 0000881-queue-check-reads-and-recovery

## Feature
- Problem: The merge queue stops on held CI runs and on a stuck check. It names no billing failure. A restart stops a step with uncommitted tracked changes.
- Adoption mode: standard-iterative
- Feature ID: 0000881-queue-check-reads-and-recovery
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As the queue, I push one empty commit when every run of the head reads `queued`, so that the checks start.
  - US-002: As the queue, I read the run conclusion when a check stays pending too long, so that a passing run counts as passed.
  - US-003: As the human, I read a stop line that names a billing failure and quotes it, so that I know the cause.
  - US-004: As the driver, I commit uncommitted tracked changes before the restart merge, so that the merge runs and the changes stay.
- Acceptance criteria confirmed: 5 (initiative self-confirmation, see the brief)
- Constraints: argument-array git and gh calls, no history rewrite, no guard widened. `src/` mirrors to `ravintio-zero/`.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no credentials. The billing reader quotes a GitHub message as data and never runs it. It cuts the quote to 300 characters.
- Data privacy: no regulated data
- Observability: standard defaults. New stop lines are plain text.
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js ESM scripts and bash tests, GitHub Actions CI, build target local
- Lint and format: none
- Components: `ravintio-zero` only. `merge-queue.mjs` gets the held-run recovery and the pending-run read. A new `billing-failure.mjs` finds the billing message. `initiative-activate.mjs` and `merge-queue.mjs` call it. `initiative-run.mjs` commits tracked changes before `mergeTip`.
- Data ownership: `ravintio-zero` owns all files this step edits.
- Deployment: pack files copied by setup.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/scripts/
- ravintio-zero/scripts/
- src/ravintio-zero/tests/
- ravintio-zero/tests/
- src/ravintio-zero/standards/
- ravintio-zero/standards/
- src/ravintio-zero/skills/
- ravintio-zero/skills/
- docs/
- plan/

## Scope
- In: held-run recovery once per wait and a run conclusion read after `MQ_PENDING_MS`.
- In: a billing failure helper with its callers, and a commit of tracked changes before the restart merge.
- In: matching rule text.
- Out: any guard widening, `gh run rerun`, billing checks elsewhere.
- Deferred: none.

## Assumptions
- `gh run list --commit {sha} --json databaseId,status,conclusion,name` works on the installed `gh`. Impact if wrong: both reads fall back to the old stop.
- A run of the head commit appears in `gh run list --commit` within one poll. Impact if wrong: the recovery waits for the next poll.

## Risks
- The empty commit restarts CI and races with a merge by a human. Likelihood low, impact low. The queue merges only after all checks pass on the new head.
- A conclusion read could pass a PR whose required check is missing. Likelihood low, impact medium. The read applies only when every run of the head is `completed` with `success`. The pipeline wait still runs.

## Dependencies
- Upstream: `pipeline-wait.mjs`, `coordinator-merge.mjs`
- Downstream: the merge queue callers in `initiative-run.mjs`
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 held runs recovery | ravintio-implement | Script change with a fake-gh suite |
| REQ-002 run conclusion read | ravintio-implement | Script change with a fake-gh suite |
| REQ-003 billing failure | ravintio-implement | New helper and two callers |
| REQ-004 restart keeps changes | ravintio-implement | Driver change with a worktree fixture |

## Repo Instructions
Read from `ravintio-overrides/instructions/`: custom-001 local git only, custom-002 prefer subagent decomposition, custom-004 ship push and raise PR, custom-006 standing setup refresh approval.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 13 Dec 2026 @ 01:05 PM local
