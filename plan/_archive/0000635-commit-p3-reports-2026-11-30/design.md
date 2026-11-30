# Design - 0000635-commit-p3-reports

## Feature
- Problem: A session can end after it writes the P3 reports. Then no commit or P3 block exists, and resume detection reports `last phase: P2`.
- Adoption mode: standard-iterative (signal: archive and `src/` present, assumed)
- Feature ID: 0000635-commit-p3-reports
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full
- Version: last known 0.176.0, bump minor. The merge queue sets the release version.

## Product Layer
- User stories:
  - US-001: As a step agent, I want P3 to commit each report as it lands, so that an early stop loses no report
  - US-002: As a step agent, I want P3 to log its block after the first report, so that the log shows P3 started
  - US-003: As a step agent, I want `resume-detect.mjs` to report an untracked P3 report with no P3 block, so that a resume knows P3 ran
- Acceptance criteria confirmed: 4
- Constraints: the script prints a fixed line, never file text, writes nothing, and exits 0.
- Integrations: none

## Architecture Layer
- Latency target: `resume-detect.mjs` finishes in under 2 seconds
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth. The script runs `git` with fixed arguments and no shell, and prints no repo text.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js scripts, bash tests, Markdown skills, GitHub Actions CI, Build target local
- Components: `ravintio-zero`, the pack that holds the validate skill, the resume script, and the resume reference
- Data ownership: `ravintio-zero` owns `plan/current/build-log.md`
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- plan/
- docs/

## Scope
- In: a validate skill rule that commits each P3 report by explicit path and logs the P3 block after the first. A `resume-detect.mjs` finding `untracked P3 report: no P3 block`. A row and a check in the resume reference. Both pack trees carry each change. A test goes in both test trees.
- Out: reports of other phases. Any change to ship or `build-log-check.mjs`.
- Deferred: nothing deferred.

## Assumptions
- The P3 reports are `verification-report.md`, `security-report.md`, and `acceptance-evidence.md` - impact if wrong: the finding misses a report.
- A report counts as untracked when `git status --porcelain` lists it with `??` - impact if wrong: a staged but uncommitted report goes unreported.

## Risks
- A test pins the resume reference table or the check count. Likelihood medium, impact low. The agent updates the pin and logs it.
- A git failure hides the finding. Likelihood low, impact low. The script prints nothing, as it does for the step branch lines.

## Dependencies
- Upstream: none.
- Downstream: none.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - resume finding | ravintio-implement | Script change with a test |
| REQ-002 - validate rule | ravintio-implement | Skill text with a test |
| REQ-003 - resume reference | ravintio-implement | Reference text with a test |

## Repo Instructions
None

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 30 Nov 2026 @ 02:07 AM CET
