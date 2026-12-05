# Design - 0000734-eval-scores-own-run

## Feature
- Problem: `eval-run.mjs` scores a plan folder that the clone inherited, and each brief stops on denied permissions.
- Adoption mode: standard-iterative
- Feature ID: 0000734-eval-scores-own-run
- Discovery: see `plan/current/discovery.md`
- Track: light
- Version: 0.189.0 to 0.190.0 (minor, the queue sets it at merge)

## Product Layer
- User stories:
  - US-001: As a maintainer, I get a score only from the run folder that the brief created, so that each score measures the brief.
  - US-002: As a maintainer, I run each brief in a sandboxed clone with no `origin` remote, so that a brief can build. The brief cannot reach my repo.
- Acceptance criteria confirmed: 5
- Constraints: no live paid eval run in this step. Stub commands verify the runner.
- Integrations: the `claude` command line and its sandbox settings

## Architecture Layer
- Latency target: not constrained
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: the runner writes sandbox settings in each clone. Bash writes stay in the sandbox. File edits stay in the clone. A start with no sandbox fails. Data classification: none regulated.
- Data privacy: no regulated data
- Observability: a failed brief keeps score 0 with a note, and `claude-output.txt` keeps the output
- Cost boundary: unchanged. A run still needs `--yes`.

## Engineering Layer
- Stack: Node.js ES modules with built-ins only, and Bash tests
- Components: `ravintio-zero` (the eval runner, its test, and its standard)
- Data ownership: the runner owns its output folder and each clone in it
- Deployment: pack files in `src/ravintio-zero/`, mirrored to `ravintio-zero/`
- API versioning: not applicable

### Decisions
- Isolation order per brief:
  1. Clone with `--no-hardlinks`.
  2. Check out the ref and read the skill commit.
  3. Clear inherited run state.
  4. Remove `origin` and write the settings.
  5. Start `claude`.
- Inherited run state: `plan/current/`, `plan/current-initiative/`, `plan/.orchestrator-active`, `plan/.orchestrator-ack`, `plan/.run-mode`, `plan/.run-speed`, and `plan/.feature-id`.
- If the clone held run state, the runner commits the removal on the detached head. It then points the only local branch, `main`, at that commit. A brief that switches branch cannot bring the state back that way.
- Settings in `.claude/settings.local.json`: sandbox on, `failIfUnavailable`, `autoAllowBashIfSandboxed`, no unsandboxed commands, no allowed network domain, `acceptEdits`, and `blockWritesOutsideWorkingDirectories`. The runner lists the file in the clone's `.git/info/exclude`.
- The runner passes `--setting-sources project,local`, so a user setting cannot widen a brief.
- The runner refuses a symlink at `.claude` or at the settings file in the clone.
- The child environment drops each `RAVINTIO_INITIATIVE_` and `RAVINTIO_STEP_` variable.
- A run folder counts only if it is a new `plan/_archive/` folder or a `plan/current/` folder that appeared after the removal. Each needs a `build-log.md`.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In:
  - REQ-001: score only the run folder that the brief created (0000722, 0000724).
  - REQ-002: clear inherited run state and the `origin` remote from each clone (0000722, 0000724).
  - REQ-003: run each brief sandboxed with the permissions it needs (0000722).
- Out: a live eval run, the briefs, the score formula, and the Langfuse report
- Deferred: the pack install in each clone (backlog entry 0000758). It blocks a meaningful live score.

## Assumptions
- Claude Code honours the sandbox keys in an untracked local settings file - impact if wrong: a live brief runs with fewer limits or cannot build. Only a live run shows it, and the chart bars one in this step.
- The `claude` login does not depend on user settings - impact if wrong: a maintainer with an `apiKeyHelper` there cannot run a brief.

## Risks
- A brief reads files outside the clone, because the sandbox limits writes and not all reads. Likelihood low, impact medium.
- Managed settings can still widen a brief. Likelihood low, impact low.
- A stub test cannot prove that the real sandbox starts. Likelihood medium, impact medium.

## Dependencies
- Upstream: none
- Downstream: step 18 adds a CI job for the Langfuse client tests.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - own run folder | ravintio-implement | script with a test |
| REQ-002 - clean clone | ravintio-implement | script with a test |
| REQ-003 - sandboxed permissions | ravintio-implement | script with a test |

## Repo Instructions
- `custom-001-local-git-only.md`: fetch, pull, push, and `gh pr create` need no approval. Commit each artifact at once. Never commit to `main`.
- `custom-002-prefer-subagent-decomposition.md`: split independent units into subagents, or state why the work cannot split.
- `custom-004-ship-push-and-raise-pr.md`: ship pushes and raises the PR. Never merge into `main`.
- `custom-006-standing-setup-refresh-approval.md`: the exact setup command needs no approval.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 05 Dec 2026 @ 01:17 AM UTC
