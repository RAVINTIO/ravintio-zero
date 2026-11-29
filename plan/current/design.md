# Design - 0000620-scan-cause-anchor-edits

## Feature
- Problem: Rule anchors add bytes and comments to files that byte cap suites measure, that setup copies, and that ratchet suites count. The plan scan has no cause that lists these consumers before an anchor edit.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000620-scan-cause-anchor-edits
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.155.0, bump minor, planned 0.156.0. The merge queue sets the released version.
- Source: backlog entry 0000606, pulled in by the step row

## Product Layer
- User stories:
  - US-001: As a pack maintainer, I want the plan scan to have an `Anchor edit` cause with three greps. The plan then lists each consumer of an edited file before P2.
  - US-002: As a pack maintainer, I want a test that checks the plan skill names the cause, so that a later edit cannot drop it.
- Acceptance criteria confirmed: 2
  - AC-001: `test-impact-causes.md` holds an `Anchor edit` cause with a rule anchor. It names three greps. The first finds `wc -c` on the edited file. The second finds the files that setup renders into installs. The third finds ratchet suites that count `assert_` lines.
  - AC-002: A regression test in both test trees checks the cause. It checks that the plan skill points to the reference. It also checks that both trees match.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Seven suites cap the scan at 21 lines. The cause makes the scan 22 lines. The step raises each cap to 22 and logs a `Rework:` line, as the chart's pin rule says. Every sentence follows `ravintio-zero/standards/writing-standards.md`.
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
- Components: `ravintio-zero`, the pack that holds the plan skill and its tests
- Data ownership: `ravintio-zero` owns the skill files and the tests. No other component writes them.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: one cause in `skills/ravintio-plan/references/test-impact-causes.md` in both trees. One regression test in each test tree. A cap raise from 21 to 22 in the suites that pin the scan size, with their regression copies.
- Out: a change to the plan `SKILL.md` text, a script that runs the greps, and a change to any other cause.
- Deferred: nothing deferred.

## Assumptions
- The scan holds 21 non-empty lines today, so one new bullet gives 22. Impact if wrong: the cap suites fail and the step reads the count again.
- Both trees stay identical. Impact if wrong: a mirror test fails and the step syncs the trees.

## Risks
- A suite pins the old scan size or the old file text. Likelihood high, impact low. The step updates each pin and logs a `Rework:` line per the chart.
- The new sentence breaks the sentence-length check of the style test. Likelihood low, impact low. The step runs the prose check on both files.

## Dependencies
- Upstream: none
- Downstream: step 14 of initiative 0000613 edits the same file and runs after this step
- Approved dependencies: none. Step 7 has no rows in the chart's Dependencies table beyond `none`.

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - anchor-edit-cause | ravintio-implement | Text edit in a reference file |
| REQ-002 - scan-pins | ravintio-implement | One regression test and seven cap raises |

## Repo Instructions
None

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 10:48 AM GMT
