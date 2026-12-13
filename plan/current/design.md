# Design - 0000883-ids-stay-unique-during-a-run

## Feature
- Problem: Two sessions took one backlog id, a step refiled existing entries, and the id, wait, and queue scripts hold open review findings.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `src/` holds source)
- Feature ID: 0000883-ids-stay-unique-during-a-run
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a coordinator, I reserve an id that no other tree of the run holds, so that two sessions never file one id.
  - US-002: As a coordinator, I get a refusal that names an open entry with the same slug, so that a step never refiles an entry.
  - US-003: As a pack maintainer, I read the initiative branch and counter in one module, so that the status warning and the reservation never disagree.
  - US-004: As a coordinator, I run the renumber helper, so that it loses no edit and names the ids of a failed run.
  - US-005: As a pack maintainer, I rely on scripts that refuse unsafe input, so that a symlink does no harm.
- Acceptance criteria confirmed: 4
- Constraints: Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. Each fix refuses more input and never less.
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
- Stack: Node scripts, bash test suites, markdown skills. Build target: local.
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`, `node ravintio-zero/scripts/pack-facts.mjs --check`, `node ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`, the one pack component
- Data ownership: `ravintio-zero` owns the scripts, the skill text, and their tests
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
- In: Sibling worktree counters in `reserve-id.mjs`. A slug filing check and its skill line. A shared initiative branch module. The 0000777 hardening of `backlog-uncommitted.mjs` and the `origin` URL check in both id scripts. A failed renumber names its old and new ids, and a second run does not finish it. The 0000811 hardening of four scripts.
- Out: Findings S-007 to S-009 of 0000739. Any change that lets a guard pass more input.
- Deferred: Nothing deferred.

## Assumptions
- Other worktrees of the repo list through `git worktree list --porcelain` - impact if wrong: the sibling read finds none and keeps today's result.
- A new test file needs a copy in both test trees - impact if wrong: the pack facts check fails.

## Risks
- A fix to `id-collisions.mjs` changes the merge queue path. Likelihood low, impact medium. The existing queue suites run in P3.
- A new skill line pushes the total past the cap. Likelihood low, impact low. The skills hold 89 free lines.

## Dependencies
- Upstream: step 1 freed the skill lines.
- Downstream: step 8 edits the ADR renumber in the same lane.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - sibling counters in reserve-id | ravintio-implement | Script change with a suite |
| REQ-002 - slug filing check | ravintio-implement | New script, skill line, and suite |
| REQ-003 - shared branch module | ravintio-implement | Refactor under existing suites |
| REQ-004 - renumber helper reread, preview, and failure line | ravintio-implement | Script change with a suite |
| REQ-005 - fetch and output safety | ravintio-implement | Script changes with a suite |
| REQ-006 - id-collisions hardening | ravintio-implement | Script change with a suite |
| REQ-007 - workflow file reads and poll clamp | ravintio-implement | Script changes with a suite |
| REQ-008 - queue base value | ravintio-implement | Script change with a suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no prompt. Merging into `main` and committing to `main` stay human-only.
- Commit granularly: each artifact is its own commit.
- Prefer subagent decomposition for independent units.
- Ship: push and raise the PR and never merge into `main`.
- Setup refresh: run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 13 Dec 2026 @ 03:53 AM CET
