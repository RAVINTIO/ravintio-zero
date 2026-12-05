---
title: "Design - 0000736-never-reword-past-a-guard"
summary: "Confirmed design for the hook block rule."
---
# Design - 0000736-never-reword-past-a-guard

## Feature

- Problem: no skill or standard tells a step what to do after a guard block
- Adoption mode: standard-iterative
- Feature ID: 0000736-never-reword-past-a-guard
- Version: 0.190.0 planned (minor over 0.189.0). The merge queue sets the released version.
- Discovery: see `plan/current/discovery.md`

## Product Layer

- User stories:
  - US-001: As the human on the loop, I read one rule in the pack, so that a step never evades a guard
- Acceptance criteria confirmed: 6, in `plan/current/feature-brief.md`
- Constraints: no guard widens, and the size caps in AC-6 hold
- Integrations: none

## Architecture Layer

- Latency target: not applicable, text only
- Availability target: not applicable, text only
- Scalability target: the orchestrator `SKILL.md` grows by 63 bytes at most
- Security: strengthens the guard rules. No auth or data change.
- Data privacy: no regulated data
- Observability: a blocked step writes a `Blocked:` line in the build log
- Cost boundary: not constrained

## Engineering Layer

- Stack: Markdown pack text and Bash test suites. Build target: local. CI: GitHub Actions.
- Components: `ravintio-zero`, the standards, skills, hooks, and setup scripts
- Data ownership: none
- Deployment: setup installs the skills
- API versioning: not applicable

Text changes:

- `hook-enforcement.md` gets a section on what to do after a block. It holds the full rule and the Write tool route.
- The Write tool route covers file content only. It never serves to run the blocked action.
- The orchestrator reference `orchestrator-exception-stops.md` gets the rule and a stop message.
- The orchestrator `SKILL.md` Pack Index row for that reference also names a hook block.
- The implement skill gets one bullet under `## Rules`.
- Both skills trigger `docs/how-zero-works.md`, so P2 checks that doc against its manifest.

## Component Paths

- src/ravintio-zero/
- ravintio-zero/

## Scope

- In: the rule in three places, the Write tool route, and one suite
- Out: hook scripts, setup, and block messages
- Deferred: the `rm-shell-guards` script advice (entry 0000766), which blocks nothing

## Assumptions

- A step reads the Pack Index before it acts on a block. If wrong, the block message still points to `hook-enforcement.md`, which holds the rule.

## Risks

- `rm-shell-guards` in `roadmap-standards.md` tells the coordinator to put a command in a script. A step could read it as a way round a guard. Likelihood low, impact medium.
- The size caps leave 63 bytes and 6 lines. A parallel step may use them first. Likelihood medium, impact low.

## Dependencies

- Upstream: none
- Downstream: none
- Approved dependencies: none

## Active Skills

None

## Skill Map

| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - hook block rule in the three places | ravintio-implement | One text unit with one suite |

## Repo Instructions

- `custom-001-local-git-only.md`: the agent may fetch, pull, push, and run `gh pr create`. Merging into `main` is human-only. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split long, independent work into parallel subagents, or state why not.
- `custom-004-ship-push-and-raise-pr.md`: at ship, push and raise the PR. Never merge into `main`.
- `custom-006-standing-setup-refresh-approval.md`: `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no question.

## Confirmation

Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 05 Dec 2026 @ 01:16 AM GMT
