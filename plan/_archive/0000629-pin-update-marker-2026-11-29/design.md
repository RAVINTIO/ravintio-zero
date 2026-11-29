# Design - 0000629-pin-update-marker

## Feature
- Problem: A planned pin update needs a `Rework:` line, and `build-log-check.mjs` then fails ship until a postmortem exists. The plan already names the pinned suite, so no failure got through.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000629-pin-update-marker
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full, with the initiative self-confirmation of I-C Run
- Version: last known 0.161.0, bump minor. The merge queue sets the released version.
- Source: backlog entry 0000586, pulled in by the step row

## Product Layer
- User stories:
  - US-001: As a step agent, I log a `Pin update:` line for a planned pin change, so that ship needs no postmortem for it.
- Acceptance criteria confirmed: 4
  - AC-001: A `Pin update: {suite}: {reason} ({ISO-8601 timestamp})` line passes check 8 when `plan/current/execution-plan.md` names the suite file. It needs no `Postmortem:` line.
  - AC-002: A `Pin update:` line whose suite the plan does not name fails the check with a finding that names the suite.
  - AC-003: Every `Rework:` line still needs a postmortem.
  - AC-004: `workflow-governance-standards.md` and `orchestrator-exception-stops.md` document the marker, and the `build-log` template lists it.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, script check
- Availability target: not applicable, script check
- Scalability target: not applicable, script check
- Security: no auth change. The check widens by one marker, approved by the human on 2026-11-28 in the chart. It passes the line only when the plan names the suite. Data classification: none.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node 20 scripts, Markdown skill text, Bash regression tests, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds the check, standards and tests
- Data ownership: `ravintio-zero` owns these files. No other component writes them.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the `Pin update:` check in `build-log-check.mjs`, the marker text in the governance standard, the exception-stops reference and the `build-log` template, and tests in both trees.
- Out: the chart row text (already written), a change to `workflow-metrics.mjs`, and any change to `Rework:` handling.
- Deferred: nothing deferred.

## Assumptions
- The plan names a suite by its file name in `execution-plan.md`. Impact if wrong: the check finds no match and the step names the file in the plan.
- `workflow-metrics.mjs` ignores a `Pin update:` line. Impact if wrong: a metrics test fails and the step adjusts it.

## Risks
- A test pins check 8 or the marker list text. Likelihood medium, impact low. The step runs the suites that `## Test impact` names first.
- Steps that edit the same standard run in other lanes. Likelihood low, impact low. The merge queue resolves a conflict.

## Dependencies
- Upstream: none
- Downstream: every later step that logs a `Pin update:` line
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - pin-update-marker | ravintio-implement | Script check with docs and a regression test |

## Repo Instructions
None

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 07:28 PM CET
