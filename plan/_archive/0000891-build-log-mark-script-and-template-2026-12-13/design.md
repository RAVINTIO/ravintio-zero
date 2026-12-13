# Design - 0000891-build-log-mark-script-and-template

## Feature
- Problem: `build-log-mark.mjs` cannot write every marker kind, cannot close a phase block, and places lines under the wrong block. Steps type lines by hand and fail the ship check.
- Adoption mode: standard-iterative (signal: source in `src/` beside `plan/_archive/`)
- Feature ID: 0000891-build-log-mark-script-and-template
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a step session, I write each marker under the open phase block, so that a P2 unit never lands under P4. (0000664)
  - US-002: As a step session, I write `In progress:`, `Tests run:`, and `Rework:` lines with the script, so that the script keeps the order. (0000671, 0000780)
  - US-003: As a step session, I close a phase block with one command, so that `End`, `Wall clock`, and `Complete:` agree. (0000759)
  - US-004: As a step session, I read the close rules in the build log template, so that the log passes the check. (0000673)
  - US-005: As a step session, I read the exact `RED:` and `GREEN:` form in the implement skill, so that detail never breaks the match. (0000712)
- Acceptance criteria confirmed: 5
- Constraints: edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. Add each new test to both test trees. The implement skill gains no lines past the cap.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: the script keeps its refusals for a symlinked log, a missing log, and a line break in a value. No guard widens.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js ES modules, bash suites, GitHub Actions CI, build target ci-only
- Lint and format: none
- Components: `src/ravintio-zero` (existing), mirrored to `ravintio-zero/`
- Data ownership: the pipeline owns `plan/current/build-log.md`
- Deployment: none
- API versioning: not applicable

## Component Paths
<!-- List every folder the plan writes. gate-write blocks writes outside this list. -->
- src/ravintio-zero/
- ravintio-zero/
- .claude/skills/
- plan/
- docs/

## Scope
- In: open-block placement, the `In progress`, `Tests run`, and `Rework` kinds, a `Close` command, template close rules, and the implement skill marker form.
- Out: any change to `build-log-check.mjs` rules, a `Pin update` kind, any guard widening.
- Deferred: none.

## Assumptions
- A closed block holds a `Complete: P{n}` line - impact if wrong: the open-block search picks the wrong block.
- Entries 0000664 and 0000712 remain open - impact if wrong: a duplicate edit. P0 checked both. The script inserts before the Summary divider. The implement skill has no exact marker form.

## Risks
- Pins on skill or template text break - likelihood medium, impact low. Mitigation: update each pin in the same step.
- The close command computes a wall clock that the check rejects - likelihood low, impact medium. Mitigation: a test runs `build-log-check.mjs` on a closed block.

## Dependencies
- Upstream: none
- Downstream: every step session that logs markers
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 to REQ-005 | ravintio-implement | Small units in a shared script and shared tests |

## Repo Instructions
- Git permissions: work on a `feat/` branch, push, raise the PR, never merge into `main`.
- Commit granularly and continuously.
- Orchestrator: prefer subagent decomposition. The units share one script and one test file, so the step builds them inline.
- Ship: push and raise the PR, never merge into `main`.
- Setup refresh: run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 13 Dec 2026 @ 03:51 AM GMT
