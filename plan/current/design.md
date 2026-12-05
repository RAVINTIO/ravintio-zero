---
title: "Design - 0000737-driver-live-stops-and-resumes"
summary: "Confirmed design for live stops and uncounted resumes in the initiative driver."
---
# Design - 0000737-driver-live-stops-and-resumes

## Feature

- Problem: the driver loses a stop that a step rewrites, and a session that ends on a `Resolved:` line uses up a resume
- Adoption mode: standard-iterative
- Feature ID: 0000737-driver-live-stops-and-resumes
- Version: 0.195.0 planned (minor over 0.194.0). The merge queue sets the released version.
- Discovery: see `plan/current/discovery.md`

## Product Layer

- User stories:
  - US-001: As the human on the loop, I keep a stop live until a step resolves it.
  - US-002: As the human on the loop, I keep both resumes after a resolved block.
- Acceptance criteria confirmed: 7, in `plan/current/feature-brief.md`
- Constraints: the change tightens a guard and widens none
- Integrations: none

## Architecture Layer

- Latency target: the driver reads the build log of a running step at least once a second
- Availability target: not applicable, local script
- Scalability target: one small file read for each running step each second
- Security: the record holds a log line as data. The driver never passes it to a shell or builds a path from it.
- Data privacy: no regulated data. The record has mode 600 in the private log folder.
- Observability: the driver prints the stop line, and a line for each uncounted resume
- Cost boundary: at most 5 uncounted resumes for each step in one driver run

## Engineering Layer

- Stack: Node scripts and Bash test suites. Build target: local. CI: GitHub Actions.
- Components: `ravintio-zero`, the driver and the roadmap standards
- Data ownership: the driver owns `plan/.initiative-logs/step-{n}.stop.json`
- Deployment: setup copies the pack
- API versioning: not applicable

Behaviour:

- A new module, `step-stops.mjs`, holds the stop record logic. The driver imports it.
- While a session runs, the driver reads the step build log each second and on each new stream event. If the live log is gone, it reads the archived log of the step.
- When the driver reads an open `Blocked:` or `Question:` line, it records the line and the count of `Resolved:` lines.
- The stop stays live until the log holds more `Resolved:` lines than the record.
- The record lives in the log folder, so a new driver reads it. It names the feature id, and the driver ignores a record for another feature.
- The driver does not count a resume if the last line that the session added to the build log is a `Resolved:` line. It skips the count for at most 5 resumes of a step.
- A real build log ends with the summary table, so the rule reads added lines and not the end of the file.
- The comparison skips the summary table, template comments, and divider lines.
- Both the serial path and the concurrent path use the same rules.

## Component Paths

- src/ravintio-zero/
- ravintio-zero/
- docs/

## Scope

- In: the two rules in `initiative-run.mjs`, their suites, the driver header, and the roadmap standards
- Out: the watcher, the status script, and the console
- Deferred: nothing

## Assumptions

- A step writes a `Blocked:` line and rewrites it in separate tool calls. If one call does both, the driver never sees the line.

## Risks

- A step that writes a stop line by mistake now stops the run, even if it removes the line. Likelihood low, impact low: a `Resolved:` line clears it.
- A loaded machine can delay a read, so a line that lives under a second may pass. Likelihood low, impact medium.

## Dependencies

- Upstream: none
- Downstream: step 7 edits the same driver after this step
- Approved dependencies: none

## Active Skills

None

## Skill Map

| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - live stop record | ravintio-implement | Driver code with a stub suite |
| REQ-002 - uncounted resume after Resolved | ravintio-implement | Driver code with a stub suite |

## Repo Instructions

- `custom-001-local-git-only.md`: the agent may fetch, pull, push, and run `gh pr create`. Merging into `main` is human-only. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split long, independent work into parallel subagents, or state why not.
- `custom-004-ship-push-and-raise-pr.md`: at ship, push and raise the PR. Never merge into `main`.
- `custom-006-standing-setup-refresh-approval.md`: `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no question.

## Confirmation

Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 05 Dec 2026 @ 04:22 a.m. GMT
