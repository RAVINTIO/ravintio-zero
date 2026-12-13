# Design - 0000878-stop-lines-and-the-step-lifecycle

## Feature
- Problem: The driver misses a timed `Resolved:` line. It also waits on a finished session with a leftover process. The watcher repeats rewritten events. It also misses a suite in a worktree.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `src/` holds source)
- Feature ID: 0000878-stop-lines-and-the-step-lifecycle
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As the coordinator, I want the driver to clear a stop on a timed `Resolved:` line, so that no step stays stopped.
  - US-002: As the coordinator, I want the driver to end a session at its `result` event, so that no leftover process holds a ready PR.
  - US-003: As the coordinator, I want the status script to name a step that wrote its result and has not exited.
  - US-004: As a step agent, I want the validate skill to name a bounded wait for a detached suite, so that no loop runs unbounded.
  - US-005: As the coordinator, I want the watcher to relay a phase event once, so that a rewritten line prints nothing new.
  - US-006: As the coordinator, I want the heartbeat to name a suite that runs in the step worktree, so that I see it run.
- Acceptance criteria confirmed: 6
- Constraints: Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. Keep today's status lines. Stay under the skill cap. Widen no guard.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth change. The driver stops only descendants of its own `claude -p` child. Log text stays data.
- Data privacy: no regulated data
- Observability: one new status line and one changed heartbeat part
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node ESM scripts, bash suites, markdown skills. Build target: local.
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`, `node ravintio-zero/scripts/pack-facts.mjs --check`, `node ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`, the one pack component
- Data ownership: `ravintio-zero` owns the scripts, skills, and tests
- Deployment: none, the pack ships as files
- API versioning: not applicable

## Component Paths
<!-- List every folder the plan writes. gate-write blocks writes outside this list. -->
- src/ravintio-zero/
- ravintio-zero/
- .claude/skills/
- plan/
- docs/

## Scope
- In: `RESOLVED_LINE` in `step-stops.mjs` and the same pattern in the status script. A `result` event stop in `runStep`. An ended-session line in the status script. Event dedupe and worktree suite detection in the watcher. A bounded-wait rule in a validate reference.
- Out: Relaxing `Blocked:` rules. Merge queue changes. Any guard widening.
- Deferred: Nothing deferred.

## Assumptions
- A leftover process descends from the `claude -p` child - impact if wrong: it stays, and the queue still runs.
- The watcher keys a phase event by its prefix and status - impact if wrong: a second `Resolved:` in one phase prints nothing.

## Risks
- A pinned suite reads the old pattern text. Likelihood medium, impact low. The step updates the pin and logs it.
- The stop signal reaches a wrong process. Likelihood low, impact high. The step signals only pids from a parent walk of the child.

## Dependencies
- Upstream: step 1 merged, so the skill cap has headroom.
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - timed Resolved line | ravintio-implement | One shared pattern and a suite |
| REQ-002 - session ends at result | ravintio-implement | Driver change with a stub session suite |
| REQ-003 - ended session in status | ravintio-implement | Status script change and a suite |
| REQ-004 - bounded suite wait text | ravintio-implement | One reference rule and a text suite |
| REQ-005 - watcher relays an event once | ravintio-implement | Watcher change and a suite |
| REQ-006 - heartbeat names a worktree suite | ravintio-implement | Watcher change and a suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no prompt. Merging into `main` and committing to `main` stay human-only.
- Commit granularly: each artifact is its own commit.
- Prefer subagent decomposition for independent units.
- Ship: push and raise the PR and never merge into `main`.
- Setup refresh: run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 13 Dec 2026 @ 03:52 AM CET
