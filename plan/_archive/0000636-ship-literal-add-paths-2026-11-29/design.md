# Design - 0000636-ship-literal-add-paths

## Feature
- Problem: Ship Step 4 does not say to write `git add` paths as literals. An agent that passes the archive folder as a shell variable gets blocked by `block-forced-add`, which cannot read the flags behind a variable. The step loses a Bash call.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000636-ship-literal-add-paths
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.171.0, bump minor, planned 0.172.0. The merge queue sets the released version.
- Source: backlog entry 0000589, pulled in by the step row

## Product Layer
- User stories:
  - US-001: As a step session, I want ship Step 4 to say that each `git add` path is a literal. The forced-add guard then never blocks the archive commit.
- Acceptance criteria confirmed: 3
  - AC-001: Rule `shp-archive-git-add` in `ravintio-ship/SKILL.md` says to write each `git add` path as a literal and never as a shell variable.
  - AC-002: A standards test in both test trees checks the sentence.
  - AC-003: The two skill trees stay identical, and the existing pins on the rule stay green.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`. The edit keeps the terms that `test-0000025-req-002-ship-agent-p7-git-add.sh` pins.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, text change
- Availability target: not applicable, text change
- Scalability target: not applicable, text change
- Security: no auth, no authorisation change. The edit widens no guard. Data classification: none, the change holds no data.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown skill text, Bash regression tests, Node 20 scripts, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds the skills and their tests
- Data ownership: `ravintio-zero` owns the skill files and the tests. No other component writes them.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: one sub-bullet under rule `shp-archive-git-add` in both skill trees. One regression test in each test tree. A `docs/` change log note if the docs record skill text changes.
- Out: a change to the `block-forced-add` hook, a change to any other ship step, and a change to the stage-by-path rules.
- Deferred: nothing deferred.

## Assumptions
- The new sentence fits the sentence limits of `writing-standards.md`. Impact if wrong: the prose check blocks the commit and the step shortens it.
- Both skill trees stay identical. Impact if wrong: a mirror test fails and the step syncs the trees.

## Risks
- A test pins text near rule `shp-archive-git-add`. Likelihood low, impact low. The step adds a sub-bullet and keeps the pinned terms.
- Step 35 edits the ship skill after this step. Likelihood low, impact low. The lane and the `After` list run step 35 later.

## Dependencies
- Upstream: none
- Downstream: step 35 of initiative 0000613 edits the same skill and runs after this step
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - literal-add-paths | ravintio-implement | Text edit with one regression test |

## Repo Instructions
None

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 10:44 PM CET
