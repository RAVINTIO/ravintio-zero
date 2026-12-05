---
title: "Design - 0000738-reserve-ids-against-base"
summary: "Confirmed design for reserving ids against the counter on the initiative branch."
---
# Design - 0000738-reserve-ids-against-base

## Feature

- Problem: a step session reserves ids from a counter that merged sibling steps have passed
- Adoption mode: standard-iterative
- Feature ID: 0000738-reserve-ids-against-base
- Discovery: see `plan/current/discovery.md`

## Product Layer

- User stories:
  - US-001: As a step session, I reserve a backlog id above the base counter, so that it is free on the initiative branch
  - US-002: As a step session, I reserve an ADR number above the base counter, so that two ADRs don't share a number
- Acceptance criteria confirmed: 5, listed in `feature-brief.md`
- Constraints: the script must not change a branch, a ref, or the working tree of the repo it reads
- Integrations: the `origin` git remote

## Architecture Layer

- Latency target: one reservation waits at most 30 seconds for each git call to `origin`
- Availability target: a reservation succeeds when `origin` is down
- Scalability target: not applicable
- Security: the script treats the chart and the remote counter as data. It accepts only a branch name of the form `initiative/{id}-{slug}`.
- Data privacy: no regulated data
- Observability: one warning line on stderr when the script can't read `origin`
- Cost boundary: not constrained

## Engineering Layer

- Stack: Node.js script, Bash tests, no new dependency. CI is GitHub Actions. Build target is local.
- Components: `ravintio-zero`, the pack
- Data ownership: `ravintio-zero` owns `plan/backlog/.next-id` and `docs/adr/.next-id`
- Approach:
  1. Find the git root of the counter file.
  2. If `plan/current-initiative/initiative.md` at that root is `active`, read its `**Branch:**` field.
  3. Read the tip of that branch on `origin`, then read the counter at the same path there.
  4. Start the block at the higher of the two values.
- Deployment: ships with the pack
- API versioning: not applicable

## Component Paths

- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope

- In: `reserve-id.mjs`, its tests, one rule in `roadmap-standards.md`, and the docs that describe the counters
- Out: ids that two unmerged steps reserve at the same time. `id-collisions.mjs` renumbers those at the base merge.
- Out: the duplicate ADR in the claude-code-launcher repo that entry 0000710 reports
- Deferred: nothing deferred

## Assumptions

- A merged step raises the counter on the initiative branch. If wrong, the base value stays stale.

## Risks

- A slow or offline `origin` delays a reservation. Likelihood low, impact low.
- Two unmerged steps still reserve one id. Likelihood medium, impact low, because the merge queue renumbers.

## Dependencies

- Upstream: none
- Downstream: every skill that reserves an id
- Approved dependencies: none

## Active Skills

None

## Skill Map

| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - base-counter | ravintio-implement | Script change with a failing test first |
| REQ-002 - adr-and-other-repos | ravintio-implement | Script change with a failing test first |

## Repo Instructions

- Git permissions: push and raise pull requests without asking. Never commit to `main` or merge into it.
- Commit after every meaningful artifact write.
- Prefer subagent decomposition for independent units, and state the reason if a task cannot be split.
- Ship pushes and raises the PR. It never merges into `main`.
- Standing approval covers `ravintio-zero/setup.sh claude-code --strict-orchestrator` only.

## Confirmation

Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 05 Dec 2026 @ 01:15 AM GMT
