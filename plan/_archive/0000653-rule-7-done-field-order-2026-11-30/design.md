# Design - 0000653-rule-7-done-field-order

## Feature
- Problem: Rule 7 of `build-log-check.mjs` skips an inline unit when its `Done:` line lists the fields out of order. A log then passes with no RED or GREEN line.
- Adoption mode: standard-iterative (signal: archive and `src/` present, assumed)
- Feature ID: 0000653-rule-7-done-field-order
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full
- Version: last known 0.172.0, bump minor. The merge queue sets the release version.

## Product Layer
- User stories:
  - US-001: As a maintainer, I want rule 7 to find `inline` in any `Done:` field, so that a swapped line cannot skip the RED check
  - US-002: As a maintainer, I want an out-of-order `Done:` line to fail the check, so that the log keeps the standard form
  - US-003: As a step agent, I want `build-log-mark.mjs Done` to refuse an unproven unit, so that a missing marker stops the run early
- Acceptance criteria confirmed: 5
- Constraints: an older `Done:` line without the class fields stays valid. A fenced example never counts.
- Integrations: none

## Architecture Layer
- Latency target: check and mark scripts finish in under 1 second on a 1000-line log
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth. Scripts read and write only the build log path they receive, and the mark script keeps its symlink refusal.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js scripts, bash tests, GitHub Actions CI, Build target local
- Components: `ravintio-zero`, the pack that holds the check script, the mark script, and the dispatch standard
- Data ownership: `ravintio-zero` owns `plan/current/build-log.md`
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- plan/
- docs/

## Scope
- In: check 7 finds `inline` or `docs` in any of the first three `Done:` fields. An out-of-order finding for `inline` outside the tier field and `docs` outside the class field. `build-log-mark.mjs Done` refuses an inline or docs unit with no earlier RED and GREEN line, and a class outside the five known classes. The dispatch standard states the early check. Both pack trees carry each change.
- Out: any other check in `build-log-check.mjs`. A rewrite of archived build logs.
- Deferred: nothing deferred.

## Assumptions
- No archived log needs a new pass of the check - impact if wrong: ship would fail an old log, which ship does not read.
- Existing tests that call `build-log-mark.mjs Done` for an inline unit with no RED line need a pin update - impact if wrong: a suite fails.

## Risks
- A mark-script refusal blocks a valid flow. Likelihood low, impact medium. The refusal names the missing marker.
- Pack trees drift. Likelihood low, impact medium. The mirror diff runs in the suite.

## Dependencies
- Upstream: step 17 (merged), which fixed where the mark script inserts a line.
- Downstream: none.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - check 7 any field order | ravintio-implement | script change with a test |
| REQ-002 - out-of-order finding | ravintio-implement | script change with a test |
| REQ-003 - early unit check in the mark script | ravintio-implement | script change with a test |
| REQ-004 - dispatch standard text | ravintio-implement | docs unit |

## Repo Instructions
- custom-001 local git only, custom-002 prefer subagent decomposition, custom-004 ship pushes and raises the PR, custom-006 standing setup refresh approval. None change this step.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 29 Nov 2026 @ 11:36 PM local (2026-11-29T23:35:54Z)
