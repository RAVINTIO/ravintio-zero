---
title: "Design - 0000749-hook-rejects-ready-without-file"
summary: "Confirmed design for a Stop hook check that rejects a Ready reply with no ready file."
---
# Design - 0000749-hook-rejects-ready-without-file

## Feature

- Problem: a step session can reply `I-D Advance: Ready:` with no ready file
- Adoption mode: standard-iterative
- Feature ID: 0000749-hook-rejects-ready-without-file
- Version: 0.202.0 planned (minor over 0.201.0). The merge queue sets the released version.
- Discovery: see `plan/current/discovery.md`

## Product Layer

- User stories:
  - US-001: As the human on the loop, I see a false `Ready:` reply rejected, so that each hand-off is real
- Acceptance criteria confirmed: 7, in `plan/current/feature-brief.md`
- Constraints: the change tightens a guard and widens none
- Integrations: the Claude Code `Stop` hook event

## Architecture Layer

- Latency target: the check adds under 1 second to a `Ready:` reply, and nothing to other replies
- Availability target: not applicable
- Scalability target: not applicable
- Security: the hook passes no reply text to a shell or a path. It runs a fixed script with an argument array.
- Data privacy: no regulated data. The block reason quotes no reply text.
- Observability: the block reason reaches the session, and the step log holds the hook response
- Cost boundary: not constrained

## Engineering Layer

- Stack: Node ESM hook, Bash tests. Build target: local. CI: GitHub Actions.
- Lint and format: `node src/ravintio-zero/scripts/prose-check.mjs check`, `node src/ravintio-zero/scripts/pack-facts.mjs --check`, `node src/ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`
- Data ownership: none. The driver owns the ready file, and the hook only reads it through the helper.
- Deployment: setup copies the hook. The initiative's approved setup run covers it.
- API versioning: not applicable

Hook change in `check-reply-writing.mjs`:

- The ready check runs first, before the output style check and the writing rules.
- It runs only when `RAVINTIO_INITIATIVE_STEP` is `1`.
- It reads the whole reply, with no 20000-character cap.
- It finds a Ready claim in two forms. The first is the `Ready:` status of stage I-D at the start of a line, after any marks, time, or `P4 Ship:`. The second is that status with a PR number, anywhere in the reply. Spaces and Markdown marks may sit between the words of the status. Case plays no part.
- It runs `ravintio-zero/scripts/initiative-ready.mjs --check` under the project root, with Node and an argument array.
- Exit 0 with the line `initiative-ready: ready holds PR #{n}` lets the reply pass, and the writing rules then run as before.
- Any other result blocks the stop. That includes a missing script, a signal, and a timeout. The hook prints `{"decision":"block","reason":...}` and exits 0.
- It blocks every such reply, also when `stop_hook_active` is true. A `Blocked:` reply holds no `Ready:` line, so the session always has a way out.
- Setup wiring does not change.

## Component Paths

- src/ravintio-zero/
- ravintio-zero/

## Scope

- In: the hook, its tests, `hook-enforcement.md`, and the docs that say the hook never blocks
- Out: `setup.sh`, `setup.ps1`, `initiative-ready.mjs`, the driver, and Codex wiring
- Deferred: nothing

## Assumptions

- Claude Code honours `decision: block` from a `Stop` hook. If wrong, the reply ends the turn as today, and the driver resumes the step.
- The `Stop` payload or the transcript holds the final reply. If neither does, the hook passes, as today.

## Risks

- A step quotes a full `Ready:` line while no ready file exists. Likelihood low, impact low. The session rewords its own reply, not a command.
- A session repeats the rejected reply. Likelihood low, impact low. The reason names the `Blocked:` way out.

## Dependencies

- Upstream: none
- Downstream: step 20 waits for all steps
- Approved dependencies: none

## Active Skills

None

## Skill Map

| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - reject a Ready reply with no ready file | ravintio-implement | A hook change with a RED run |

## Repo Instructions

- `custom-001-local-git-only.md`: the agent may fetch, pull, push, and run `gh pr create`. Merging into `main` is human-only. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split long, independent work into parallel subagents, or state why not.
- `custom-004-ship-push-and-raise-pr.md`: at ship, push and raise the PR. Never merge into `main`.
- `custom-006-standing-setup-refresh-approval.md`: `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no question.

## Confirmation

Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 06 Dec 2026 @ 02:22 AM GMT
