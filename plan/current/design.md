# Design - 0000840-driver-watcher-report-stops

## Feature
- Problem: The status script, the watcher, the driver, and the pipeline wait miss stops and running suites. The coordinator reads a stopped step as running.
- Adoption mode: standard-iterative (assumed from its only signal, `plan/_archive/` beside `src/`)
- Feature ID: 0000840-driver-watcher-report-stops
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a coordinator, I see each open stop in the status script, so that a stopped step never reads as running.
  - US-002: As a coordinator, I see the last event and a running suite in the heartbeat, so that quiet is not stale.
  - US-003: As a coordinator, I see a stop that a step asked before it wrote a build log.
  - US-004: As a step, I exit the pipeline wait at once on a conflicting PR.
  - US-005: As a maintainer, I close the open security findings on the stop record.
  - US-006: As a coordinator, I limit the full suites that run at once.
  - US-007: As a coordinator, I get a shared doc resolver that stops for the human before any file joins the list.
- Acceptance criteria confirmed: 4
- Constraints: edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. No change widens a guard.
- Integrations: `gh pr view` for the wait

## Architecture Layer
- Latency target: each new suite runs in under 20 seconds
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth. The scripts read tracked and driver files. Data classification: public repo text. Entry 0000798 closes the open findings S-001 to S-006.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node ESM scripts, Bash suites, no new package. Build target local, CI GitHub Actions.
- Lint and format: the prose check and the pack format checks
- Components: `ravintio-zero` holds the scripts, skills, standards, and suites.
- Data ownership: `ravintio-zero` owns the stop records and the scripts. Build logs stay read only to the status script and the watcher.
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the wanted outcome of each of the ten entries, and the resolver with its suites for entry 0000823.
- Out: any file joining `scripts/shared-files.mjs`. The human approves each file first.
- Deferred: each file for the shared list, until the human approves it.

## Assumptions
- The step 4 stop record format stays as it is - impact if wrong: the status reader needs a format change.
- `ps` lists the clean-clone processes of a step - impact if wrong: the heartbeat misses a running suite.

## Risks
- The resolver widens a guard: likelihood medium, impact high. The shipped list stays empty and the step stops at P3 for approval.
- Concurrent edits to the watcher and status scripts by step 22: likelihood low, impact low. Step 22 runs after this step.

## Dependencies
- Upstream: `step-stops.mjs`, `initiative-status.mjs`, `initiative-watch.mjs`, `initiative-run.mjs`, `pipeline-wait.mjs`, `shared-files.mjs`.
- Downstream: step 22 edits docs and `gate-write`.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| Status and stop record work | ravintio-implement | Scripts with suites through TDD |
| Watcher and driver work | ravintio-implement | Scripts with suites through TDD |
| Wait and resolver work | ravintio-implement | Scripts with suites through TDD |

## Repo Instructions
- Git: fetch, pull, push, and raise PRs without asking. Never commit to `main` or merge into it. Commit after each artifact.
- Subagents: split long work into parallel subagents where the units are independent.
- Ship: push and raise the PR, never merge into `main`.
- Setup refresh: run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking, and only that exact command.

## Confirmation
Human confirmed this design before proceeding: no. The initiative self-confirms it as `draft-accepted (initiative)`. // Date and Time confirmed: 06 Dec 2026 @ 03:51 PM
