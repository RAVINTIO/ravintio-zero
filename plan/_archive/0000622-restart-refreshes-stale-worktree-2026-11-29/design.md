# Design - 0000622-restart-refreshes-stale-worktree

## Feature
- Problem: A restarted driver reuses a step worktree without a fast-forward. The step then misses chart edits that landed during the stop. A step that finishes ship but writes no `ready` file stops the initiative after two resumes. The watcher reports an archived build log as the phase of a running step.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000622-restart-refreshes-stale-worktree
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.162.0, bump minor, planned 0.163.0. The merge queue sets the released version.
- Backlog entries: 0000599 comes from the step row. The queue items `driver-queues-green-archived-pr` and `watcher-no-archived-phase` add 0000674 and 0000675. The step pulls in all three. Entry 0000678 holds the stale check gap that 0000599 also named.

## Product Layer
- User stories:
  - US-001: As the coordinator, I want a restarted step to start from the current chart, so that a late chart edit reaches it.
  - US-002: As the coordinator, I want the driver to queue a green archived PR, so that nobody writes `ready` by hand.
  - US-003: As the coordinator, I want the watcher to read only a running step's own log, so that the heartbeat names the right phase.
- Acceptance criteria confirmed: 8
  - AC-001: A restarted step has a worktree head behind the initiative ref and no commits of its own. The driver fast-forwards the head to that ref and prints one `I-C Run: Refreshed:` line.
  - AC-002: A restarted step with commits of its own keeps its worktree head, and the driver prints nothing about it.
  - AC-003: If the fast-forward fails, the driver prints `I-C Run: Blocked:` with the step and the git error, and stops.
  - AC-004: A step ends with no `ready` file. Its PR is open into the initiative branch, every check passed, and the head holds no `plan/current/` file. The driver writes `ready` and prints one line that names the step, the PR, and the reason. The step gets no resume.
  - AC-005: A step with a failing or pending check, or a head that holds `plan/current/`, still resumes.
  - AC-006: In concurrent mode the heartbeat of a step with no worktree build log reads `step {n}: no build log yet` and names no phase.
  - AC-007: A worktree build log at P1 prints phase P1.
  - AC-008: The serial watcher reads an archived build log only if its folder starts with the running step's feature id. Otherwise it prints `no build log yet`.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`. The driver keeps its rule to write nothing outside the repo.
- Integrations: `gh` for the PR lookup (through `RAVINTIO_GH_BIN` in tests), `git` for worktree moves.

## Architecture Layer
- Latency target: not applicable, scripts run per step
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth change. The driver passes branch names to `gh` and `git` as arguments and never to a shell. The auto-ready write covers only a green, archived PR into the initiative branch. Data classification: none.
- Data privacy: no regulated data
- Observability: one driver output line per refresh and per auto-ready
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node 20 scripts (`initiative-run.mjs`, `initiative-watch.mjs`), Bash regression tests, Markdown standards, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds the driver, the watcher, their tests, and the roadmap standard
- Data ownership: `ravintio-zero` owns the scripts and tests. The driver owns the `ready` and `running` control files.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In:
  - Refresh a reused step worktree with a fast-forward before the session starts (0000599).
  - Queue a green archived step PR with no `ready` file (0000674).
  - Read only the running step's build log in the watcher (0000675).
  - Regression tests in both test trees, and a roadmap standard update.
- Out: the merge queue wait on a stale check, a change to `merge-queue.mjs`, and a change to the resume cap.
- Deferred: the stale check wait of 0000599, filed as entry 0000678. It blocks nothing in this step.

## Assumptions
- `gh pr list --json statusCheckRollup` lists every check of the PR head. Impact if wrong: the driver queues a PR with a check it never saw, so the rule requires a non-empty rollup.
- A step with no commits of its own has a head that is an ancestor of the initiative ref. Impact if wrong: the driver refreshes nothing and the step runs on an old chart, as today.
- Both pack trees stay identical. Impact if wrong: a mirror test fails and the step syncs the trees.

## Risks
- The driver writes `ready` for a PR whose checks later change. Likelihood low, impact medium. The merge queue still runs its own archive and title checks before the merge.
- A fast-forward fails on a dirty worktree. Likelihood low, impact low. The driver stops with the git error and the coordinator cleans the worktree.
- A suite pins the driver or watcher header text. Likelihood medium, impact low. The step updates the pin and logs a `Rework:` line per the chart.

## Dependencies
- Upstream: step 8 (merged)
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - refresh-stale-worktree | ravintio-implement | Script change with one regression test |
| REQ-002 - queue-green-archived-pr | ravintio-implement | Script change with fixture tests |
| REQ-003 - watcher-own-build-log | ravintio-implement | Script change with fixture tests |

## Repo Instructions
Four files in `ravintio-overrides/instructions/` apply: local git only, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 08:21 p.m. GMT
