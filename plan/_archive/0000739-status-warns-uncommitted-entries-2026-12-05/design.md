---
title: "Design - 0000739-status-warns-uncommitted-entries"
summary: "Confirmed design for warning about untracked backlog entries and renumbering the ones that clash."
---
# Design - 0000739-status-warns-uncommitted-entries

## Feature

- Problem: sessions outside the driver leave backlog entries uncommitted, and their ids clash with merged entries
- Adoption mode: standard-iterative
- Feature ID: 0000739-status-warns-uncommitted-entries
- Discovery: see `plan/current/discovery.md`

## Product Layer

- User stories:
  - US-001: As a coordinator, I see each untracked backlog entry in the status view, so that I can act while the run goes on
  - US-002: As a coordinator, I renumber clashing entries with one command at delivery, so that I make no manual edits
- Acceptance criteria confirmed: 6, listed in `feature-brief.md`
- Constraints: the status script writes no file and uses no network. The helper never stages, commits, or edits a tracked entry.
- Integrations: the local git repo, and the `origin` remote for the helper

## Architecture Layer

- Latency target: the status view of a 60-step chart still runs in under 2 seconds
- Availability target: the status view prints when git fails
- Scalability target: not applicable
- Security: git runs only at a root that holds a `.git` entry, with the guards that `reserve-id.mjs` uses. Folder names, file text, and the chart are data. The helper refuses a symlink.
- Data privacy: no regulated data
- Observability: one status line for each untracked entry
- Cost boundary: not constrained

## Engineering Layer

- Stack: Node.js scripts, Bash tests, no new dependency. CI is GitHub Actions. Build target is local.
- Components: `ravintio-zero`, the pack
- Data ownership: `ravintio-zero` owns `plan/backlog/` and `plan/backlog/.next-id`
- Approach:
  1. A new script, `backlog-uncommitted.mjs`, lists each folder under `plan/backlog/` that git tracks no file in.
  2. It reads `plan/backlog/.next-id` and the entry folders from the initiative branch, from the local refs. If both the `origin` ref and the local ref exist, it takes the higher counter.
  3. An entry clashes if its id is at or below that counter.
  4. `initiative-status.mjs` imports the script and prints one warning line for each untracked entry.
  5. Run directly, the script prints the renumber plan. With `--apply` it fetches the branch first, then renumbers.
  6. It takes new ids from `reserve-id.mjs`. It skips any id at or below the base counter and any id another untracked entry keeps.
  7. It renames each folder and rewrites the old ids in the files of all untracked entries, in one pass.
- Deployment: ships with the pack
- API versioning: not applicable

## Component Paths

- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope

- In: the new script, the status warning, their tests, the delivery rule in `roadmap-standards.md`, one ADR, and the docs
- Out: references to an old id in tracked files. Those refer to the merged entry that holds the id.
- Out: the web console. It keeps its current view.
- Out: a commit of the renumbered entries. The coordinator lands them.
- Deferred: nothing deferred

## Assumptions

- A reference to a renumbered id inside an untracked entry means the untracked sibling. If wrong, the reference moves to the wrong entry. The plan output lets the coordinator check first.

## Risks

- A stale local ref hides a clash in the status view. Likelihood medium, impact low, because the helper fetches before it renumbers.
- The helper edits files that git can't restore. Likelihood low, impact medium. It writes nothing without `--apply`.

## Dependencies

- Upstream: `reserve-id.mjs`
- Downstream: the initiative skill, which reports from the status output
- Approved dependencies: none

## Active Skills

None

## Skill Map

| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - status-warning | ravintio-implement | Script change with a failing test first |
| REQ-002 - renumber-helper | ravintio-implement | Script change with a failing test first |

## Repo Instructions

- Git permissions: push and raise pull requests without asking. Never commit to `main` or merge into it.
- Commit after every meaningful artifact write.
- Prefer subagent decomposition for independent units, and state the reason if a task cannot be split.
- Ship pushes and raises the PR. It never merges into `main`.
- Standing approval covers `ravintio-zero/setup.sh claude-code --strict-orchestrator` only.

## Confirmation

Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 05 Dec 2026 @ 04:23 AM GMT
