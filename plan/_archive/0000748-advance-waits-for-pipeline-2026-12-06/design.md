# Design - 0000748-advance-waits-for-pipeline

## Feature
- Problem: a step can write `ready` before the pipeline finishes. A base merge can leave duplicate ids, a hand-edited index, or a PR title that differs from the chart.
- Adoption mode: standard-iterative
- Feature ID: 0000748-advance-waits-for-pipeline
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a step agent, I wait for the pipeline run of the PR head, so that `ready` never follows a partial check list
  - US-002: As a step agent, I run `id-collisions.mjs` after a base merge, so that no two files share an id
  - US-003: As a step agent, I regenerate a conflicted backlog index, so that it is never edited by hand
  - US-004: As a coordinator, I mark a renaming queue item with the new title, so that the PR title check passes
- Acceptance criteria confirmed: 8
- Constraints: pack edits go in `src/ravintio-zero/` with a mirror in `ravintio-zero/`. New tests go in both test trees.
- Integrations: GitHub through the `gh` command

## Architecture Layer
- Latency target: the wait returns within one poll interval (default 15 seconds) after the last run finishes. It gives up after 60 minutes.
- Availability target: not applicable
- Scalability target: not applicable
- Security: `gh` and `git` run with argument arrays and no shell. Run names and queue item text are data and never reach a shell. Any doubt exits non-zero.
- Data privacy: no regulated data
- Observability: each script prints one line with its verdict and reason
- Cost boundary: one `gh run list` call per poll

## Engineering Layer
- Stack: Markdown skills and standards, Node.js ESM with no new packages, Bash tests, GitHub Actions. Build target: local
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs` and the pack format checks
- Components: `ravintio-zero`, the pack
- Data ownership: `ravintio-zero` owns its scripts, skills, standards, and tests
- Deployment: none, the pack installs with `setup.sh`
- API versioning: not applicable

Decisions:

1. A new script, `pipeline-wait.mjs`, reads `gh run list --branch {branch} --json databaseId,workflowName,headSha,status,conclusion`. The branch defaults to the current branch and `--sha` defaults to `HEAD`.
2. The script judges the newest run of each workflow for the head. It exits 0 only when every one has finished as `success`, `skipped`, or `neutral`.
3. If `.github/workflows/ravintio.yml` exists, the script also requires a run of the workflow that the file names. A repo without the file needs at least one run for the head.
4. A failed run exits 1 at once. A timeout also exits 1. A usage error exits 2. The script retries a failed `gh` read until the timeout.
5. `initiative-activate.mjs` runs the same wait after its check watch when the repo holds the pipeline workflow.
6. I-D Advance and the ship skill run the wait on the first push and on the closing push, before `ready`.
7. `id-collisions.mjs` gains a command line. It reads the merge parents of `HEAD`, or `HEAD` and `MERGE_HEAD` during a merge. With neither, and no `--ours` and `--theirs`, it exits 2.
8. The command stages its changes, prints one `renumbered:` line for each or `renumbered: none`, and never commits.
9. Rule `rm-advance-mergeable`, rule `advance-index-rebuild`, and the ship skill name the command. A new rule covers a conflict in `plan/backlog/index.md`.
10. A queue item that renames a step carries a `**Chart title:** {title}` line. `initiative-queue.mjs check` compares it with the step row on the base ref.
11. If the titles differ, the check prints an `I-D Advance: Blocked:` line that names the item, and exits 1. The line never prints the title text.
12. The coordinator writes the title into the chart row before it clears the item. The initiative skill and the I-C Run queue rule say so.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/

## Scope
- In: `pipeline-wait.mjs`, `initiative-activate.mjs`, `id-collisions.mjs`, `initiative-queue.mjs`, the roadmap standards, the ship and initiative skills, and tests
- Out: the check wait in `merge-queue.mjs` and in the driver, and every hook
- Deferred: the partial check list in the merge queue and the driver. P4 files it as a backlog entry. It blocks nothing in this step.

## Assumptions
- `gh run list` lists the pipeline run before its jobs appear in `gh pr checks` - impact if wrong: the wait polls longer. It still requires the pipeline workflow.
- A consumer keeps the pipeline workflow at `.github/workflows/ravintio.yml` - impact if wrong: the wait requires only that every listed run finished.

## Risks
- A path filter stops the pipeline workflow on some PR, and the wait times out. Likelihood low, impact medium. The pack template has no path filter.
- A test pins text that this step edits. Likelihood medium, impact low. Update the pin in this step.

## Dependencies
- Upstream: none
- Downstream: every later initiative step and activation
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - pipeline-wait | ravintio-implement | A new script and its callers through the TDD loop |
| REQ-002 - id-collisions-command | ravintio-implement | A command line and rule text with tests |
| REQ-003 - index-conflict-rule | ravintio-implement | One rule with its test |
| REQ-004 - renamed-step-title | ravintio-implement | A queue check and rule text with tests |

## Repo Instructions
Read from `ravintio-overrides/instructions/`:

- `custom-001-local-git-only.md`: git permissions. The agent may fetch, pull, push, and run `gh pr create`. Only the human commits to `main` or merges into it. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split long tasks into parallel subagents, or state why a task cannot split.
- `custom-004-ship-push-and-raise-pr.md`: ship pushes and raises the PR, and never merges into `main`.
- `custom-006-standing-setup-refresh-approval.md`: the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no further approval.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 06 Dec 2026 @ 02:22 UTC
