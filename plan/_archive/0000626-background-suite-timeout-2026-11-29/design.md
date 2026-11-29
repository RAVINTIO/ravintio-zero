# Design - 0000626-background-suite-timeout

## Feature
- Problem: A background suite run stops at the 10-minute default, but the pack suite needs about 25 minutes. A step that follows the pack text loses a run and about 10 minutes.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000626-background-suite-timeout
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.152.0, bump minor, planned 0.153.0. The merge queue sets the released version.
- Source: backlog entry 0000601, pulled in by the step row

## Product Layer
- User stories:
  - US-001: As a maintainer, I want step 4 to name a `timeout` of 7200000, so that a 25-minute run ends with its own result.
  - US-002: As a maintainer, I want the P3 rule to name the same `timeout`, so that the clean-clone run lasts past 10 minutes.
- Acceptance criteria confirmed: 2
  - AC-001: `orchestrator-p0-start-actions.md` names a background `timeout` of 7200000 for the baseline suite run.
  - AC-002: `ravintio-validate-and-accept/SKILL.md` names a background `timeout` of 7200000 for the clean-clone suite run.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, text change
- Availability target: not applicable, text change
- Scalability target: not applicable, text change
- Security: no auth, no authorisation change. Data classification: none, the change holds no data.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown skill text, Bash regression tests, Node 20 scripts, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds both skills and its tests
- Data ownership: `ravintio-zero` owns the skill files and the tests. No other component writes them.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable
- Entry correction: the entry names "step 15" of Discovery Start Actions. The baseline run is step 4 of that list. The edit goes in step 4.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: one sentence in step 4 of `orchestrator-p0-start-actions.md` naming the background `timeout` of 7200000. One sentence in the `p3-clean-clone` rule of `ravintio-validate-and-accept/SKILL.md`. One regression test in each test tree. A `docs/` change log note if the docs record skill rules.
- Out: a change to `clean-clone-test.mjs`, a change to any other background command, a change to the driver, and a change to CI timeouts.
- Deferred: nothing deferred.

## Assumptions
- The Bash tool accepts a `timeout` of 7200000 on a background command, as the chart's Decisions row states. Impact if wrong: the sentence names a limit the host rejects, and a later step corrects the number.
- Both skill trees stay identical. Impact if wrong: a mirror test fails and the step syncs the trees.

## Risks
- A test pins the old step 4 text. Likelihood low, impact low. The step updates the pin and logs a `Rework:` line per the chart.
- The sentence breaks the sentence-length check of the style test. Likelihood low, impact low. The step runs the prose check on both files.

## Dependencies
- Upstream: none
- Downstream: step 18 of initiative 0000613 edits the same file and runs after this step
- Approved dependencies: none. Step 13 has no rows in the chart's Dependencies table beyond `none`.

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - p0-baseline-timeout | ravintio-implement | Text edit with one regression test |
| REQ-002 - p3-clean-clone-timeout | ravintio-implement | Text edit with one regression test |

## Repo Instructions
None

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 09:04 AM CET
