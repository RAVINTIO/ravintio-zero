# Design - 0000633-monitor-expiry-rearm

## Feature
- Problem: A Monitor expires after 10 minutes with no event, also in persistent mode. A step that waits for a 30-minute suite with a Monitor re-arms it three or more times, and each re-arm costs a turn. The suite rules name only the end marker and the process id.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000633-monitor-expiry-rearm
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.161.0, bump minor, planned 0.162.0. The merge queue sets the released version.
- Source: backlog entry 0000591, pulled in by the step row

## Product Layer
- User stories:
  - US-001: As a step session, I want the suite rules to name the Monitor expiry and a wait that never expires. A long suite then costs no extra turns.
- Acceptance criteria confirmed: 3
  - AC-001: Rule `p0-start-baseline` in `orchestrator-p0-start-actions.md` names the 10-minute Monitor expiry, the re-arm on the same end marker, and the wait form that does not expire.
  - AC-002: Rule `orc-p3-fast-suite-wait` in `ravintio-validate-and-accept/SKILL.md` names the same.
  - AC-003: A standards test in both test trees checks both rules, and the two skill trees stay identical.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`. The edits keep the terms that `test-0000557-req-001-safe-suite-wait.sh` and `test-0000626-req-001-baseline-timeout.sh` pin.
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
- Wait form decision: the entry offers two choices. The design names both. The preferred form runs the suite as the background command itself, with a 7200000 timeout. The step waits for the exit notification, so no Monitor expires. A step that uses a Monitor re-arms it on the same end marker after each 10-minute expiry. The rule also says to run the suite as the background command itself. A subshell that the shell sends to the background makes the command exit at once.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: one sub-bullet under rule `p0-start-baseline` and one under rule `orc-p3-fast-suite-wait`, in both skill trees. One regression test in each test tree. A `docs/` change log note if the docs record skill text changes.
- Out: a change to the Monitor tool, a change to any script, and a change to the 7200000 timeout.
- Deferred: nothing deferred.

## Assumptions
- The new sentences fit the sentence limits of `writing-standards.md`. Impact if wrong: the prose check blocks the commit and the step shortens them.
- Both skill trees stay identical. Impact if wrong: a mirror test fails and the step syncs the trees.

## Risks
- A test pins the text of the two rules. Likelihood medium, impact low. The step adds sub-bullets and keeps the pinned terms, so no pin should fail.
- Step 21 edits the same file after this step. Likelihood low, impact low. The lane runs steps in order.

## Dependencies
- Upstream: step 19 of initiative 0000613 (merged), which edited the same file
- Downstream: step 21 of initiative 0000613 edits the same file and runs after this step
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - monitor-expiry-rearm | ravintio-implement | Text edit with one regression test |

## Repo Instructions
None

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 7:27 PM CET
