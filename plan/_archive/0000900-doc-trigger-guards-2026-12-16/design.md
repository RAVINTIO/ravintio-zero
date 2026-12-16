# Design - 0000900-doc-trigger-guards

## Feature
- Problem: `ship` can pass a stale doc, and a Ready reply can name the wrong PR.
- Adoption mode: standard-iterative
- Feature ID: 0000900-doc-trigger-guards
- Discovery: see `plan/current/discovery.md`
- Version: 0.228.0 to plan with (minor). The merge queue sets the released version.

## Product Layer
- User stories: US-001 to US-003 in `plan/current/feature-brief.md`
- Acceptance criteria confirmed: 7
- Constraints: no option widens a guard or a check
- Integrations: none

## Architecture Layer
- Latency target: the reply hook keeps its 10 second check timeout
- Availability target: not applicable
- Scalability target: not applicable
- Security: treat the manifests and reply text as untrusted input. A file name never adds an output line.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node scripts and Bash test suites. No frontend, database, or cloud.
- Lint and format: none
- Components: `ravintio-zero`, the pack
- Data ownership: unchanged
- Deployment: unchanged
- API versioning: not applicable

Choices:

- `runShip` lists the manifests with `git ls-tree` at `HEAD` and reads each one there. `check` still reads the working tree.
- `globToRegex` gains the `s` flag. `*` already excludes only `/`.
- `ship` prints a file name that holds a control character as a JSON string.
- For a Ready claim, every PR number after the status on its line must equal the confirmed number. A bare `#{n}` counts.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the three backlog entries
- Out: the working tree reads of `check`, and the writing check of the reply hook
- Deferred: nothing deferred

## Assumptions
- A Ready status line names only the step's own PR. If wrong, the hook blocks a correct reply until the line drops the other number.

## Risks
- A test may pin a working tree read in `ship`. Likelihood low, impact low.

## Dependencies
- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - ship reads committed manifests | ravintio-implement | Script change with a suite |
| REQ-002 - globs match newline names | ravintio-implement | Matcher change with a suite |
| REQ-003 - Ready check compares PR numbers | ravintio-implement | Hook change with a suite |

## Repo Instructions
The four files in `ravintio-overrides/instructions/` apply:

- `custom-001-local-git-only.md`: fetch, pull, push, and raise PRs. Never commit to `main` or merge into it.
- `custom-002-prefer-subagent-decomposition.md`: split long, independent work into subagents, or state why not.
- `custom-004-ship-push-and-raise-pr.md`: ship pushes and raises the PR, and never merges into `main`.
- `custom-006-standing-setup-refresh-approval.md`: the exact setup refresh command needs no confirmation.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 16 Dec 2026 @ 12:56 AM
