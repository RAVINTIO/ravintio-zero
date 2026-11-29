# Design - 0000614-step-temp-variable

## Feature
- Problem: Claude Code's Bash tool replaces `TMPDIR` in every command, so the private `{worktree}/.t` folder of ADR-0352 goes unused. Step scratch lands in the shared `/tmp/claude-{uid}`. When `mktemp` also fails, setup suites run in the step worktree or in `/`.
- Adoption mode: standard-iterative (signal: archive beside source)
- Feature ID: 0000614-step-temp-variable
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As the driver, I set `RAVINTIO_STEP_TMP={worktree}/.t` for each step session, so that the session has a folder name that Claude Code does not replace.
  - US-002: As the test runner, I make my run folder under `$RAVINTIO_STEP_TMP` if it names an existing folder. Suite scratch then stays in the worktree.
  - US-003: As the test runner, I set `GIT_CEILING_DIRECTORIES` to the run folder. A suite that expects no git repo then sees none.
  - US-004: As the agent, I put my scratch under `$RAVINTIO_STEP_TMP` when the driver sets it, so that I never write to the shared folder.
  - US-005: As a suite, I stop with a failure when `mktemp` returns nothing, so that I never run in the current folder or in `/`.
- Acceptance criteria confirmed: 5 (one per story, with ADR-0352 revised)
- Constraints: Node only, no new dependency. When the variable is unset or its folder is missing, behaviour stays as it is today. Nothing deletes a path by name in a shared folder.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no credentials and no new network use. The run folder keeps mode 0700 from `mktemp -d`.
- Data privacy: no regulated data
- Observability: a workspace helper that fails prints one line that names the failed `mktemp` call
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node (driver script), bash (runner and suites), markdown (standards, skill, ADR). CI is GitHub Actions. Build target: local.
- Components: `ravintio-zero` only. `src/ravintio-zero/` is the source and `ravintio-zero/` is its mirror.
- Data ownership: the driver owns `{worktree}/.t`. The runner owns each run folder it makes under it.
- Deployment: none
- API versioning: not applicable

## Component Paths
<!-- gate-write blocks writes outside this list. -->
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/
- .t/

## Scope
- In: `initiative-run.mjs` sets `RAVINTIO_STEP_TMP`. `run-tests.sh` uses it. The runner sets `GIT_CEILING_DIRECTORIES` to the run folder. The implement skill, testing standards, and roadmap standards name the variable. The workspace helpers and `test-0000034-req-001` fail when `mktemp` returns nothing. ADR-0352 gains a revision. Four new tests, in both test trees.
- Out: removing scratch from earlier runs. Changing the sandbox. Any change to `TMPDIR` handling by Claude Code.
- Deferred: nothing deferred.

## Assumptions
- Claude Code passes an unknown variable such as `RAVINTIO_STEP_TMP` through to the Bash tool. Impact if wrong: the agent sees no variable and keeps today's behaviour.
- A suite that makes a workspace calls `mktemp` through a helper or directly. Impact if wrong: a suite can still run with an empty workspace path. The step lists each hit it finds.

## Risks
- A suite that expects the run folder to sit outside a git repo fails if the ceiling is wrong. Likelihood low, impact medium. Test 3 covers it.
- A path under `.t` exceeds the 104-character socket limit. Likelihood low, impact low. The driver already stops for a path that is too long.

## Dependencies
- Upstream: ADR-0352 and its driver and runner code.
- Downstream: step 8 (opt-in step sandbox) builds on this step.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - driver sets the variable | ravintio-implement | Node change with a stub-claude test |
| REQ-002 - runner uses the variable | ravintio-implement | bash change with a test |
| REQ-003 - runner sets the git ceiling | ravintio-implement | bash change with a test |
| REQ-004 - scratch rule in standards and skill | ravintio-implement | pack text with a rule test |
| REQ-005 - failed mktemp stops the suite | ravintio-implement | bash change with a test |

## Repo Instructions
- custom-001: local git only.
- custom-002: prefer subagent decomposition for long tasks.
- custom-004: ship pushes and raises the PR.
- custom-006: standing setup refresh approval.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 29 Nov 2026 @ 09:05 AM local time.
