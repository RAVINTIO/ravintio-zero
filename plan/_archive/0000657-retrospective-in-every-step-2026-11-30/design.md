# Design - 0000657-retrospective-in-every-step

## Feature
- Problem: Ship lets a step finish with `Retrospective: none`, so the initiative retrospective has no record for that step. A step session also replied `Ready:` with no `ready` file. That stopped the driver for about five hours.
- Adoption mode: standard-iterative (signal: archive and `src/` present, assumed)
- Feature ID: 0000657-retrospective-in-every-step
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full
- Version: last known 0.176.0, bump minor. The merge queue sets the release version.
- Backlog entries: 0000651, 0000686

## Product Layer
- User stories:
  - US-001: As a maintainer, I want ship to write a retrospective in every step, so that each step has a record
  - US-002: As a coordinator, I want delivery to list each step with no retrospective, so that a gap shows before the initiative PR
  - US-003: As a maintainer, I want a step to read `ready` back before it replies `Ready:`, so that a missing file never stops the driver
- Acceptance criteria confirmed: 6
- Constraints: outside an initiative, `Retrospective: none` stays valid with a stated reason. A missing record never blocks delivery.
- Integrations: none

## Architecture Layer
- Latency target: the new check script finishes in under 1 second on 100 records
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth. `initiative-ready.mjs` keeps its symlink refusals and mode 600. The new script reads only `plan/retrospectives/` and the initiative file.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js scripts, bash tests, GitHub Actions CI, Build target local
- Components: `ravintio-zero`, the pack that holds the ship skill, the roadmap standards, and the ready helper
- Data ownership: `ravintio-zero` owns `plan/retrospectives/` records and the step control folder protocol
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- plan/
- docs/

## Scope
- In: Ship in an initiative step writes a retrospective and stops with `Blocked:` if the skill writes none. Outside an initiative, `Retrospective: none` needs `({reason})`. A script `initiative-retro-check.mjs` lists each initiative step with no record in `plan/retrospectives/`, and I-E Delivery runs it. `initiative-ready.mjs --pr` reads the file back and prints `Ready:` only if it holds the PR number. Ship and I-D Advance state that `ready` is the last action and that a failed read-back means `Blocked:`. Both pack trees carry each change.
- Out: the driver. A hook that rejects a `Ready:` reply with no `ready` file. The driver's resume count for sessions that end on a `Resolved:` line.
- Deferred: the hook and the driver resume count, filed as two new backlog entries. The hook needs the reply writing hook. The resume count belongs to the driver lane.

## Assumptions
- Ship already commits the record, so the check can read it from the step branch - impact if wrong: delivery reports a false gap.
- The run-mode record name starts with the feature id - impact if wrong: the check misses records.

## Risks
- A forced record slows a short step. Likelihood medium, impact low. The skill writes a short record.
- Pins on `rm-ship-retro` and `rm-ship-initiative-ready` text fail. Likelihood medium, impact low. The plan updates them as `Pin update:`.
- Pack trees drift. Likelihood low, impact medium. The mirror diff runs in the suite.

## Dependencies
- Upstream: step 23 (merged), which fixed ship archive paths.
- Downstream: none.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - ship writes a step retrospective | ravintio-implement | docs unit with a pin test |
| REQ-002 - delivery check script | ravintio-implement | script change with a test |
| REQ-003 - ready read-back in the helper | ravintio-implement | script change with a test |
| REQ-004 - ship and I-D Advance text for ready | ravintio-implement | docs unit with a pin test |

## Repo Instructions
- custom-001 local git only, custom-002 prefer subagent decomposition, custom-004 ship pushes and raises the PR, custom-006 standing setup refresh approval. None change this step.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 30 Nov 2026 @ 02:07 AM local (2026-11-30T02:07:00Z)
