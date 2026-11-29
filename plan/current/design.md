# Design - 0000631-sentinel-own-call

## Feature
- Problem: A step wrote the sentinel and its P0 artifacts in one Bash command. The `gate-write` hook checks the sentinel before the command runs, so it blocked the whole command and the step lost a call.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000631-sentinel-own-call
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.155.0, bump minor, planned 0.156.0. The merge queue sets the released version.
- Source: backlog entry 0000587, pulled in by the step row

## Product Layer
- User stories:
  - US-001: As a maintainer, I want a call of its own for the sentinel, so that `gate-write` blocks no call.
- Acceptance criteria confirmed: 2
  - AC-001: The `p0-start-sentinel` action in `orchestrator-p0-start-actions.md` says to write the sentinel in a call of its own, before any `plan/` artifact.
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
- Entry correction: the entry names "step 4" of Discovery Start Actions. The sentinel is step 6, rule `p0-start-sentinel`. The edit goes in step 6.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: one sentence in step 6 of `orchestrator-p0-start-actions.md`. It says to write the sentinel in its own call, before any `plan/` artifact. One regression test in each test tree. A `docs/` change log note if the docs record skill rules.
- Out: a change to the `gate-write` hook, a change to the order of the start actions, and a change to any other start action.
- Deferred: nothing deferred. Entry 0000588 (step 19) covers the design-first order and root paths.

## Assumptions
- The sentence fits the sentence limits of `writing-standards.md`. Impact if wrong: the prose check blocks the commit and the step shortens it.
- Both skill trees stay identical. Impact if wrong: a mirror test fails and the step syncs the trees.

## Risks
- A test pins the order or the text of step 6. Likelihood medium, impact low. `test-0000559-req-001-baseline-first.sh` and `test-0000023-req-002-marker-commit-lifecycle.sh` read the rule. The step updates a pin if it fails and logs a `Rework:` line per the chart.
- Step 19 edits the same file after this step. Likelihood low, impact low. The lane runs steps in order, so no conflict arises.

## Dependencies
- Upstream: step 13 of initiative 0000613 (merged), which edited step 4 of the same file
- Downstream: step 19 of initiative 0000613 edits the same file and runs after this step
- Approved dependencies: none. Step 18 has no rows in the chart's Dependencies table beyond `none`.

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - sentinel-own-call | ravintio-implement | Text edit with one regression test |

## Repo Instructions
None

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 10:48 AM CET
