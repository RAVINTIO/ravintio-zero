# Design - 0000632-design-first-root-paths

## Feature
- Problem: A step wrote its P0 artifacts in one Bash command before `design.md` existed, and `gate-write` blocked it. A second command used `cd plan/current` and a bare file name. The hook resolved the name against the call's folder, read it as a path outside the design, and blocked it again.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000632-design-first-root-paths
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.158.0, bump minor, planned 0.159.0. The merge queue sets the released version.
- Source: backlog entry 0000588, pulled in by the step row

## Product Layer
- User stories:
  - US-001: As a maintainer, I want P0 to write `design.md` first and use root paths, so that `gate-write` blocks no call.
- Acceptance criteria confirmed: 2
  - AC-001: A P0 start action in `orchestrator-p0-start-actions.md` has two parts. It says to write `design.md` in a call of its own before any write outside `plan/` and `docs/`. It also says to write each path from the repo root.
  - AC-002: A standards test in both test trees checks that sentence, and the two skill trees stay identical.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`.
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
- Components: `ravintio-zero`, the pack that holds the skill and its tests
- Data ownership: `ravintio-zero` owns the skill files and the tests. No other component writes them.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable
- Entry correction: the entry says "before any other `plan/current/` artifact". `gate-write` always permits paths under `plan/`, so the build log and `discovery.md` need no design. The hook blocks a write outside `plan/` and `docs/` when `design.md` is missing. The sentence names that boundary, so it does not clash with the start actions that write the build log and `discovery.md` first.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: one sub-bullet under step 6 of `orchestrator-p0-start-actions.md`. It has two parts. Write `design.md` in a call of its own before any write outside `plan/` and `docs/`. Write each path from the repo root. One regression test in each test tree. A `docs/` change log note if the docs record skill rules.
- Out: a change to the `gate-write` hook, a change to the order of the start actions, and a change to any other start action.
- Deferred: nothing deferred.

## Assumptions
- The sentence fits the sentence limits of `writing-standards.md`. Impact if wrong: the prose check blocks the commit and the step shortens it.
- Both skill trees stay identical. Impact if wrong: a mirror test fails and the step syncs the trees.

## Risks
- A test pins the text of step 6. Likelihood medium, impact low. `test-0000631-req-001-sentinel-own-call.sh` reads the rule. The step adds to the rule and keeps the pinned text, so no pin should fail.
- Step 20 edits the same file after this step. Likelihood low, impact low. The lane runs steps in order.

## Dependencies
- Upstream: step 18 of initiative 0000613 (merged), which edited step 6 of the same file
- Downstream: step 20 of initiative 0000613 edits the same file and runs after this step
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - design-first-root-paths | ravintio-implement | Text edit with one regression test |

## Repo Instructions
None

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 12:53 PM CET
