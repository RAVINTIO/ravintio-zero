---
title: "Design - 0000740-restart-merges-initiative-tip"
summary: "Confirmed design for a driver restart that merges the initiative tip into a step worktree with commits of its own."
---
# Design - 0000740-restart-merges-initiative-tip

## Feature

- Problem: a restarted step worktree with a commit of its own stays behind the initiative tip
- Adoption mode: standard-iterative
- Feature ID: 0000740-restart-merges-initiative-tip
- Version: 0.207.0 planned (minor over 0.206.0). The merge queue sets the released version.
- Discovery: see `plan/current/discovery.md`

## Product Layer

- User stories:
  - US-001: As the human on the loop, I see a restarted step start on the initiative tip, so that it never runs against missing scripts
- Acceptance criteria confirmed: 6, in `plan/current/feature-brief.md`
- Constraints: the change widens no guard. A conflict outside the shared files still stops the step.
- Integrations: `coordinator-merge.mjs`, `id-collisions.mjs`, and git

## Architecture Layer

- Latency target: the merge adds under 5 seconds to a restart
- Availability target: not applicable
- Scalability target: not applicable
- Security: every git call and every script call takes an argument array. File text is data.
- Data privacy: no regulated data
- Observability: the driver prints `I-C Run: Merged:` or `I-C Run: Blocked:` to the step log
- Cost boundary: not constrained

## Engineering Layer

- Stack: Node ESM driver, Bash tests. Build target: local. CI: GitHub Actions.
- Lint and format: `node src/ravintio-zero/scripts/prose-check.mjs check`, `node src/ravintio-zero/scripts/pack-facts.mjs --check`, `node src/ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`
- Data ownership: none. The driver owns the step worktree.
- Deployment: the pack copies the driver. The initiative's approved setup run covers it.
- API versioning: not applicable

Change in `refreshWorktree` of `initiative-run.mjs`:

- A head equal to the tip, or ahead of it, stays as it is.
- A head behind the tip, with no commit of its own, fast-forwards as before.
- A head with its own commits and no tip commit in its history runs the merge.
- The merge runs `coordinator-merge.mjs --base {tip} --id {feature id}` in the worktree. The script resolves conflicts on the shared files, rebuilds the backlog index, and raises the counters.
- The driver then runs `id-collisions.mjs --ours {merge}^1 --theirs {merge}^2` and commits any change with the subject `{feature id}: Renumber colliding ids`.
- If the script exits 1, the worktree has no merge in progress. The driver stops with `I-C Run: Blocked: step {n} worktree could not merge the initiative branch.` and the first line of the script error, which names the files.
- A success prints `I-C Run: Merged: step {n} worktree merged the initiative branch`.

## Component Paths

- src/ravintio-zero/
- ravintio-zero/

## Scope

- In: `refreshWorktree`, its tests, the `driver-refresh-worktree` rule, the header comment of the driver, and docs that describe the refresh
- Out: `coordinator-merge.mjs`, `shared-files.mjs`, `id-collisions.mjs`, and the merge queue
- Deferred: nothing

## Assumptions

- `coordinator-merge.mjs` aborts its merge when a conflict falls outside the shared files. If wrong, the worktree keeps a merge in progress, and the driver stops with `Blocked:` anyway.
- The root copy of the scripts runs, so the worktree needs none of the later scripts. If wrong, the call fails and the step stops.

## Risks

- A merge commit lands on the step branch before the step's own PR. Likelihood medium, impact low. The queue already merges the tip into the PR branch.
- A renumber leaves a line half changed. Likelihood low, impact low. The step reads its own diff at P3.

## Dependencies

- Upstream: none
- Downstream: step 20 waits for all steps
- Approved dependencies: none

## Active Skills

None

## Skill Map

| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - merge the tip into a restarted worktree | ravintio-implement | A driver change with a RED run |

## Repo Instructions

- `custom-001-local-git-only.md`: the agent may fetch, pull, push, and run `gh pr create`. Merging into `main` is human-only. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split long, independent work into parallel subagents, or state why not.
- `custom-004-ship-push-and-raise-pr.md`: at ship, push and raise the PR. Never merge into `main`.
- `custom-006-standing-setup-refresh-approval.md`: `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no question.

## Confirmation

Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 06 Dec 2026 @ 05:30 AM GMT
