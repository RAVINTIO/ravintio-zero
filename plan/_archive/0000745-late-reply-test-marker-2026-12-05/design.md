---
title: "Design - 0000745-late-reply-test-marker"
summary: "Confirmed design for ordering the late reply test case without a fixed sleep."
---
# Design - 0000745-late-reply-test-marker

## Feature

- Problem: the late reply test case depends on a 0.12 second sleep and fails under CI load
- Adoption mode: standard-iterative
- Feature ID: 0000745-late-reply-test-marker
- Version: 0.199.0 planned (minor over 0.198.0). The merge queue sets the released version.
- Discovery: see `plan/current/discovery.md`

## Product Layer

- User stories:
  - US-001: As the human on the loop, I see the late reply case pass under load, so that the merge queue keeps running
- Acceptance criteria confirmed: 5, in `plan/current/feature-brief.md`
- Constraints: no hook change, and no guard widens
- Integrations: none

## Architecture Layer

- Latency target: the late reply case ends within the 5 reads of the hook, at 50 milliseconds between reads
- Availability target: the suite passes 20 runs in a row under a parallel load
- Scalability target: not applicable, one test case
- Security: no auth or data change. The preload file lives in the temp folder of the suite and loads into one hook run.
- Data privacy: no regulated data
- Observability: a marker file records that the write followed a read
- Cost boundary: not constrained

## Engineering Layer

- Stack: Bash test suite with a Node preload file. Build target: local. CI: GitHub Actions.
- Lint and format: `node src/ravintio-zero/scripts/prose-check.mjs check`, `node src/ravintio-zero/scripts/pack-facts.mjs --check`, `node src/ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`, the pack tests
- Data ownership: none
- Deployment: not applicable
- API versioning: not applicable

Test change:

- The suite writes a CommonJS preload file in its temp folder.
- The preload wraps `readFileSync` in the hook process. After the first read of the late transcript, it appends the late reply and writes a marker file.
- The first read returns the old content. Only a reread can find the reply, whatever the load.
- The case asserts that the marker exists.
- A control case loads the same preload with the write off. It shows that the hook ends within its reread bound and gives no warning.
- The fixed sleep and the background writer go.

## Component Paths

- src/ravintio-zero/
- ravintio-zero/

## Scope

- In: the late reply case of `test-0000320-req-004-final-reply-prefix.sh` in both test trees
- Out: `check-reply-prefix.mjs` and other suites
- Deferred: nothing

## Assumptions

- The hook keeps reading the transcript with `readFileSync` from `node:fs`. If wrong, no marker appears and the case fails.

## Risks

- A parallel step edits the same suite. Likelihood low, impact low.
- Node changes how a preload reaches ESM imports. Likelihood low, impact low. The marker assertion fails and names the cause.

## Dependencies

- Upstream: none
- Downstream: step 20 waits for all steps
- Approved dependencies: none

## Active Skills

None

## Skill Map

| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - late reply ordered after the first read | ravintio-implement | A test change with a RED run |

## Repo Instructions

- `custom-001-local-git-only.md`: the agent may fetch, pull, push, and run `gh pr create`. Merging into `main` is human-only. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split long, independent work into parallel subagents, or state why not.
- `custom-004-ship-push-and-raise-pr.md`: at ship, push and raise the PR. Never merge into `main`.
- `custom-006-standing-setup-refresh-approval.md`: `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no question.

## Confirmation

Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 05 Dec 2026 @ 08:31 AM GMT
