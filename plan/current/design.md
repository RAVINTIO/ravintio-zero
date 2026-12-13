# Design - 0000877-skill-line-cap-leaves-headroom

## Feature
- Problem: All skill files hold 1720 of 1720 lines. The next added line fails the cap suites.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `src/` holds source)
- Feature ID: 0000877-skill-line-cap-leaves-headroom
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a pack maintainer, I move rule text into `references/` files, so that the skills fit well under the cap.
  - US-002: As a pack maintainer, I get the free lines recorded in the plan for a skill edit, so that parallel steps see the headroom.
- Acceptance criteria confirmed: 4
- Constraints: Keep every rule anchor unique. Never raise the cap. Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth change. Data classification: public pack text. No guard or hook widens.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: markdown skills, bash test suites, Node scripts. Build target: local.
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`, `node ravintio-zero/scripts/pack-facts.mjs --check`, `node ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`, the one pack component
- Data ownership: `ravintio-zero` owns the skill text and its tests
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
- In: Move blocks from `ravintio-ship`, `ravintio-implement`, and `ravintio-validate-and-accept` to new `references/` files with a pointer line in each skill. Add a plan rule that records the free lines under the cap. Add a headroom test. Close 0000787.
- Out: Raising the cap. Rewording or removing any rule. Changes to `ravintio-plan` or the orchestrator beyond one rule and one table cell.
- Deferred: Nothing deferred.

## Assumptions
- A moved rule keeps its anchor, so anchor-based suites pass - impact if wrong: a suite fails and the step updates its pin.
- The installed `.claude/skills/` copies come from `sync-installed.mjs` - impact if wrong: the sync check fails and the step re-runs it.

## Risks
- A suite greps a moved block in `SKILL.md` by file path. Likelihood medium, impact low. The step updates the pin and logs it.
- A later step edits the same skill and conflicts. Likelihood low, impact low. The chart lane `cap` runs this step first.

## Dependencies
- Upstream: none
- Downstream: every later step that adds skill lines
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - move blocks to references | ravintio-implement | Markdown moves with a headroom test |
| REQ-002 - record free lines in plans | ravintio-implement | One plan rule and one test |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no prompt. Merging into `main` and committing to `main` stay human-only.
- Commit granularly: each artifact is its own commit.
- Prefer subagent decomposition for independent units.
- Ship: push and raise the PR and never merge into `main`.
- Setup refresh: run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 13 Dec 2026 @ 01:47 AM CET
