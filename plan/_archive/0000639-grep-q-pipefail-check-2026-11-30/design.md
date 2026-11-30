# Design - 0000639-grep-q-pipefail-check

## Feature
- Problem: 61 test suites set `pipefail` and pipe into `grep -q`. The writer can fail with SIGPIPE after the first match, so the pipeline fails at random.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs)
- Feature ID: 0000639-grep-q-pipefail-check
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a maintainer, I run the suite, so that a new `| grep -q` in a suite that sets `pipefail` fails the run.
  - US-002: As a maintainer, I read the existing suites, so that the change converts each hit or lists it as reviewed with a reason.
- Acceptance criteria confirmed: 3
- Constraints: edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`. A new test goes in both test trees. Plan version 0.182.0 (minor).
- Integrations: none

## Architecture Layer
- Latency target: the style test runs in under 5 seconds
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth. No data classification applies.
- Data privacy: no regulated data
- Observability: the style test prints the file and line of each hit
- Cost boundary: not constrained

## Engineering Layer
- Stack: Bash and Node test suites, GitHub Actions CI, build target local
- Components: `ravintio-zero`, the component pack that holds the test suites
- Data ownership: `ravintio-zero` owns the suites and the reviewed-exceptions file
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- plan/
- docs/

## Scope
- In: a style test in both test trees that fails on `| grep -q` (any option cluster with `q`) in a suite that sets `pipefail`. A conversion of each hit that a test can check, by dropping `q` and sending the output to `/dev/null`. A reviewed-exceptions file for each hit left in place, with a reason.
- Out: scripts outside the suites. PowerShell suites.
- Deferred: nothing deferred.

## Assumptions
- Dropping `-q` and redirecting output to `/dev/null` keeps each assertion's result, because grep then reads all input. Impact if wrong: a converted suite changes result and the suite run shows it.
- The `grep` options in each hit are `q` combined with `F`, `E`, `i`, or `x`. Impact if wrong: the conversion script skips the line and the style test lists it.

## Risks
- A bulk edit of 61 suites breaks one of them. Likelihood medium, impact medium. Each converted suite runs solo before and after, and CI runs the full suite.
- The suite run takes longer than the tool limit. Likelihood medium, impact low. The chart row sends the full run to CI.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - style test for `grep -q` under `pipefail` | ravintio-implement | One unit tested with the TDD loop |
| REQ-002 - convert or list each existing hit | ravintio-implement | One mechanical change checked by the style test and by solo suite runs |

## Repo Instructions
- custom-001 (local git only): git permissions. Push feat branches, raise PRs, never commit or merge to `main`, except `gh pr merge --squash` into `initiative/*`. Commit after every artifact.
- custom-002 (target: orchestrator): split long tasks into parallel subagents when units are independent.
- custom-004 (target: ship): push and raise the PR without asking, never merge into `main`.
- custom-006 (target: refresh-setup): standing approval for `ravintio-zero/setup.sh claude-code --strict-orchestrator` only.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 30 Nov 2026 @ 04:35 AM local
