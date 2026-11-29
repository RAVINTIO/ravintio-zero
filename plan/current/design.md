# Design - 0000615-queue-refuses-unarchived-plan

## Feature
- Problem: The merge queue can squash a step PR whose branch still holds `plan/current/`, and the leftover folder then conflicts with the next step.
- Adoption mode: standard-iterative (signal: archive beside source)
- Feature ID: 0000615-queue-refuses-unarchived-plan
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As the queue, I stop when the PR head holds `plan/current/`, so that an unarchived run never reaches the initiative branch.
  - US-002: As the queue, I stop when the head holds no `plan/_archive/{feature-id}-*/build-report.md`, so that a run with no archive never merges.
- Acceptance criteria confirmed: 3
- Constraints: Node only, no new dependency. Every git and gh call takes an argument array. The queue never rewrites pushed history.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: git runs with no shell. The check reads a ref name and a fixed path pattern, and never builds a command from head contents.
- Data privacy: no regulated data
- Observability: the stop prints one `I-D Advance: Blocked:` line that names the step, the PR, and the missing archive
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node script, bash tests
- Components: `ravintio-zero` pack. `merge-queue.mjs` gains a head-tree check.
- Data ownership: the queue owns no data. It reads the PR head tree.
- Deployment: pack files in `src/ravintio-zero/`, mirrored to `ravintio-zero/`
- API versioning: not applicable
- Method: after `cmdRun` fetches the base and head and before it checks the head out, a function lists `origin/{head}` with `git ls-tree -r --name-only`. It stops if any path starts with `plan/current/`. It also stops if no path matches `plan/_archive/{feature-id}-*/build-report.md`. The stop makes no commit, push, or merge. The roadmap standards describe the check.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the head-tree check in `merge-queue.mjs run`, three tests in both test trees, the roadmap standards text, and the version and docs records.
- Out: archiving the run for a step, and any change to ship's archive step.
- Deferred: none

## Assumptions
- The head ref exists on `origin` when the check runs, because `cmdRun` fetches it first - impact if wrong: the listing fails. The queue then stops with the git error.

## Risks
- A suite pins the merge-queue header or the standards text (likelihood medium, impact low). P1 runs the test impact scan.
- Existing queue fixtures use heads with no archive (likelihood high, impact low). The new check stops them, so P1 plans a fixture update for each.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - refuse plan/current | ravintio-implement | Node change with a bash test |
| REQ-002 - require the archive build report | ravintio-implement | Node change with a bash test |
| REQ-003 - clean head merges | ravintio-implement | Bash test on the existing merge path |

## Repo Instructions
- Git: the agent may fetch, pull, push, and run `gh pr create` without asking. Commit to a `feat/` branch after each artifact. Committing to `main` and merging into `main` are human-only. The one exception is `gh pr merge --squash` into `initiative/*` after a clean P3 and green CI, which a queue step never does.
- Decomposition: split long tasks into parallel subagents unless they share state, depend on each other, or are too small.
- Ship: push the branch and raise the PR with `gh pr create`. Never merge into `main`. Report a failed push exactly and stop.
- Setup refresh: the approved command is exactly `ravintio-zero/setup.sh claude-code --strict-orchestrator`.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 29 Nov 2026 @ 09:04 AM GMT
