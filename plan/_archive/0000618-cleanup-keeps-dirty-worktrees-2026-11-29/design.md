# Design - 0000618-cleanup-keeps-dirty-worktrees

## Feature
- Problem: `initiative-cleanup.mjs` runs `git worktree remove --force` on each step worktree. The flag drops uncommitted and untracked files. A step that ends with unsaved work loses it at delivery.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000618-cleanup-keeps-dirty-worktrees
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.161.0, bump minor, planned 0.162.0. The merge queue sets the released version.
- Source: backlog entry 0000610, pulled in by the step row

## Product Layer
- User stories:
  - US-001: As a maintainer, I want delivery cleanup to keep a worktree with unsaved work, so that no step loses uncommitted or unpushed work.
- Acceptance criteria confirmed: 4
  - AC-001: The script runs `git worktree remove` without `--force`.
  - AC-002: A worktree with an uncommitted or untracked file stays. Ignored files such as `.t/` do not count. The script prints `I-E Delivery: Kept: {path} has uncommitted files`.
  - AC-003: A worktree whose branch has commits that are not on `origin` stays. The script prints `I-E Delivery: Kept: {path} has unpushed commits`.
  - AC-004: A clean, pushed worktree goes, and `git worktree list` no longer shows it. The final report lists each kept worktree.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, local script
- Availability target: not applicable, local script
- Scalability target: not applicable, local script
- Security: no auth change. The edit narrows deletion, so it widens no guard. The symlink refusals stay. Data classification: none.
- Data privacy: no regulated data
- Observability: standard defaults, one `Kept:` line for each kept worktree
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node 20 script, Bash regression tests, Markdown docs, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds the script and its tests
- Data ownership: `ravintio-zero` owns the script, tests, and docs. No other component writes them.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable
- Unpushed rule: a branch with an upstream counts commits with `git rev-list --count @{upstream}..HEAD`. A branch with no upstream counts commits not reachable from any `origin` ref with `git rev-list --count HEAD --not --remotes=origin`. If the repo has no `origin` remote, the check cannot fail a worktree, so a fixture repo with no remote removes a clean worktree.
- Order: the dirty check runs first. A worktree that fails both checks prints the uncommitted line only.
- A failed git status or rev-list keeps the worktree with a `Kept:` line that names the error. Failure never removes.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the removal change in `initiative-cleanup.mjs` in both trees, with its header comment. One test file in each test tree. The doc lines that say cleanup removes each worktree.
- Out: moving the logs and control folders, queue reporting, and the lock check.
- Deferred: nothing deferred.

## Assumptions
- `git status --porcelain` omits ignored files. Impact if wrong: `.t/` would keep every worktree, and the test finds it.
- The existing 0000581 test makes clean worktrees on a repo with no `origin`. Impact if wrong: that test fails and the step updates the fixture with a `Rework:` line.

## Risks
- A test pins the cleanup text. Likelihood medium, impact low. `test-0000581-req-001-004-cleanup-script.sh` reads the script output. The step keeps every existing line.
- Another step edits the same docs. Likelihood low, impact low. The lane runs steps in order.

## Dependencies
- Upstream: none. The step edits a script no earlier step of this initiative touched.
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - keep-dirty-worktrees | ravintio-implement | Script change with regression tests |

## Repo Instructions
- custom-001 (local git only): push `feat/` branches and raise PRs freely. Merging into `main` is human-only. Commit after every artifact.
- custom-002 (prefer subagent decomposition): split long tasks into parallel subagents, or state why a task cannot split.
- custom-004 (ship pushes and raises the PR): ship pushes and runs `gh pr create`, and never merges into `main`.
- custom-006 (standing setup refresh approval): run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking, and no other form.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 07:26 PM GMT
