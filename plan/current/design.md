# Design - 0000884-adr-renumber-covers-every-reference

## Feature
- Problem: A renumber after a base merge left a spaced ADR reference and a missed id. The command never told the step.
- Adoption mode: standard-iterative (signal: archive beside source)
- Feature ID: 0000884-adr-renumber-covers-every-reference
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a step, I see `ADR {id}` rewritten on the lines the PR added, so that no comment keeps the old number (0000800)
  - US-002: As a step, I see a warning for each added line that still holds an old id (0000800)
  - US-003: As a step, I run the command after a hand rename and it finishes with no error (0000810)
  - US-004: As a step, I see a collision that the command cannot fix named in a line, and the exit code is 1 (0000810)
- Acceptance criteria confirmed: 6 (see `feature-brief.md`)
- Constraints: every existing suite on `id-collisions.mjs` keeps passing. Both trees hold the same file.
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth change. Data classification: none. The script keeps reading every path as a literal and never commits.
- Data privacy: no regulated data
- Observability: the command prints one line for each change, warning, and unresolved collision
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js and Bash suites. CI is GitHub Actions. Build target: local.
- Lint and format: none
- Components: `ravintio-zero` pack, which holds `scripts/id-collisions.mjs`
- Data ownership: the pack component owns its files. No dataset.
- Deployment: none. The installed copy under `ravintio-zero/` mirrors `src/ravintio-zero/`.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/

## Scope
- In: the four script changes, their suites in both trees, and the docs that name the command.
- Out: the PR body, any `SKILL.md` edit.
- Deferred: nothing deferred.

Design choices:
- 0000836 is already built (commit 2869ec27). The step closes the entry and builds nothing for it.
- `renumberCollisions` keeps returning an array of changes. The array also carries a `warnings` property and an `unresolved` property. Existing callers read the array and see no change.
- A collision stays unresolved when the target name already exists. The renumber skips a PR file that the agent renamed away.
- The command prints `warning:` lines and `unresolved:` lines after the `renumbered:` lines. It exits 1 when any unresolved line prints, and stays at exit 0 for a warning.

## Assumptions
- A hand-renamed ADR leaves the PR file absent from the index - impact if wrong: the skip never triggers and the command still fails.
- Callers ignore extra properties on the returned array - impact if wrong: a caller breaks.

## Risks
- A suite pins the exact output of the command. Likelihood low, impact low. The pinning suites catch it in P2.
- The `ADR {id}` rewrite changes a line that means something else. Likelihood low, impact low. The rewrite stays on Markdown lines that the PR added.

## Dependencies
- Upstream: none
- Downstream: the I-D Advance base merge and the merge queue call the command
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - spaced ADR reference (0000800) | ravintio-implement | A script change with a suite |
| REQ-002 - missed id warning (0000800) | ravintio-implement | Same script, same suite |
| REQ-003 - hand-renamed ADR (0000810) | ravintio-implement | Same script, same suite |
| REQ-004 - unfixable collision (0000810) | ravintio-implement | Same script, same suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no asking. Work on a `feat/` branch. Never commit to `main` or merge into `main`.
- Commit granularly and continuously.
- Prefer subagent decomposition for long tasks.
- Ship pushes and raises the PR and never merges into `main`.
- Standing approval for the setup refresh: only the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator`.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 15 Dec 2026 @ 10:47 AM local
