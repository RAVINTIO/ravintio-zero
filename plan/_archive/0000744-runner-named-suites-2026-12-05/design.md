# Design - 0000744-runner-named-suites

## Feature
- Problem: a step runs affected suites in a hand-written loop, which reports false failures and can stop responding.
- Adoption mode: standard-iterative
- Feature ID: 0000744-runner-named-suites
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a step agent, I name suites to `run-tests.sh`, so that they run as in a full run
  - US-002: As a step agent, I get the name of a suite past its time limit, so that the step goes on
- Acceptance criteria confirmed: 6
- Constraints: pack edits go in `src/ravintio-zero/` with a mirror in `ravintio-zero/`. New tests go in both test trees.
- Integrations: none

## Architecture Layer
- Latency target: the time limit adds under 1 second to each suite
- Availability target: not applicable
- Scalability target: not applicable
- Security: the runner accepts only names of suite files in `tests/` and `tests/regression/`. It never runs another path.
- Data privacy: no regulated data
- Observability: the runner prints one line that names each suite that passes the limit
- Cost boundary: not constrained

## Engineering Layer
- Stack: Bash, a short inline Perl program, Markdown. No new packages. Build target: local
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`, `node ravintio-zero/scripts/pack-facts.mjs --check`, `node ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`, the pack
- Data ownership: `ravintio-zero` owns its runner, skills, and tests
- Deployment: none, the pack installs with `setup.sh`
- API versioning: not applicable

Decisions:

1. `run-tests.sh` takes suite names as arguments. A name is a suite file name, such as `test-x.sh`. A `regression/` prefix selects the regression copy. A path to a file in either folder also works.
2. The runner checks every name before the first suite. An unknown name exits 2 and runs nothing.
3. A named run uses the same pre-flight, environment, tree check, and summary as a full run. It refuses `RAVINTIO_SHARD`.
4. Each suite in each run has a time limit of 1800 seconds. `RAVINTIO_SUITE_TIMEOUT` sets another whole number of seconds from 1.
5. An inline Perl program in the runner enforces the limit. At the limit it stops the suite and its child processes. A new helper file would break the many fixtures that copy only the runner.
6. If `perl` is missing, the runner prints one warning and runs with no limit.
7. In quiet mode the runner captures suite output in a file. A process that outlives its suite then cannot hold the runner.
8. The implement skill tells a step to run affected suites as arguments of the runner.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/

## Scope
- In: `run-tests.sh`, the implement skill, the test README, and tests
- Out: `run-tests.ps1`, CI jobs, and suite speed
- Deferred: nothing deferred

## Assumptions
- No suite needs more than 1800 seconds - impact if wrong: a valid suite fails, and `RAVINTIO_SUITE_TIMEOUT` raises the limit.
- `perl` and `ps` exist where `run-tests.sh` runs - impact if wrong: the limit does not apply or leaves child processes.

## Risks
- A suite starts a process that leaves its process tree, and the limit does not stop it. Likelihood low, impact low.
- A fixture suite pins runner text that moves. Likelihood medium, impact low. Update the pin in this step.

## Dependencies
- Upstream: none
- Downstream: every later run that uses the pack
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - named-suites | ravintio-implement | Runner change through the TDD loop |
| REQ-002 - suite-time-limit | ravintio-implement | Runner change through the TDD loop |

## Repo Instructions
Read from `ravintio-overrides/instructions/`:

- `custom-001-local-git-only.md`: git permissions. The agent may fetch, pull, push, and run `gh pr create`. Only the human commits to `main` or merges into it. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split long tasks into parallel subagents, or state why a task cannot split.
- `custom-004-ship-push-and-raise-pr.md`: ship pushes and raises the PR, and never merges into `main`.
- `custom-006-standing-setup-refresh-approval.md`: the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no further approval.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 05 Dec 2026 @ 08:32 UTC
