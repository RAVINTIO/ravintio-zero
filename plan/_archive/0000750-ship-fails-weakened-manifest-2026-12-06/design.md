# Design - 0000750-ship-fails-weakened-manifest

## Feature
- Problem: a branch can weaken a doc manifest to pass the docs checks, and ship says nothing.
- Adoption mode: standard-iterative
- Feature ID: 0000750-ship-fails-weakened-manifest
- Discovery: see `plan/current/discovery.md`

## Product Layer
- User stories:
  - US-001: As a reviewer, I get a failure for `mode: starter` on a base manifest, so that no rule turns into a warning
  - US-002: As a reviewer, I get one ship line for each removed `update_when` glob and raised limit, so that I can judge each one
- Acceptance criteria confirmed: 4
- Constraints: pack edits go in `src/ravintio-zero/` with a mirror in `ravintio-zero/`. New tests go in both test trees.
- Integrations: none

## Architecture Layer
- Latency target: the compare runs one `git show` pair for each changed manifest and ends in under 5 seconds
- Availability target: not applicable
- Scalability target: not applicable
- Security: the script reads both manifest versions from commits, so an uncommitted edit changes nothing. It treats manifest text as data. It prints each glob quoted and cut to 200 characters.
- Data privacy: no regulated data
- Observability: one line for each finding
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js ESM with no new packages, Markdown skills, Bash tests, GitHub Actions. Build target: local
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs` and `node ravintio-zero/scripts/docs-check.mjs check`
- Components: `ravintio-zero`, the pack
- Data ownership: `ravintio-zero` owns its scripts, skills, docs, and tests
- Deployment: none, the pack installs with `setup.sh`
- API versioning: not applicable

Decisions:

1. `docs-check.mjs ship` compares each changed file under `docs/manifest/` that ends in `.yml`. It reads the merge base version and the `HEAD` version.
2. A manifest that the base holds and that gains `mode: starter` fails ship.
3. A manifest that the base does not hold passes, in starter mode too.
4. Ship prints one line for each `update_when` glob that the base holds and `HEAD` does not. A deleted manifest loses all its globs.
5. Ship prints one line for each limit that `HEAD` raises. The lines of decisions 4 and 5 do not fail ship.
6. A changed manifest that is invalid at `HEAD` fails ship, even if the working tree copy is valid.
7. The ship skill copies each weakening line into the PR body, so that the reviewer sees it.

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/

## Scope
- In: `docs-check.mjs ship`, the ship skill rule, living docs, and tests
- Out: `docs-check.mjs check`, the write hook, and other manifest keys
- Deferred: nothing deferred

## Assumptions
- A manifest keeps its path while its doc does - impact if wrong: a renamed doc gets a new manifest in starter mode. The PR diff shows the rename.

## Risks
- A true limit raise adds a line that the reviewer must read. Likelihood medium, impact low.
- A branch renames a doc to get a new starter manifest. Likelihood low, impact medium. Ship prints each glob that the deleted manifest held.

## Dependencies
- Upstream: none
- Downstream: every later ship run in a repo with doc manifests
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - starter-mode-fails | ravintio-implement | Script change through the TDD loop |
| REQ-002 - weakening-report | ravintio-implement | Same script and suite |

## Repo Instructions
Read from `ravintio-overrides/instructions/`:

- `custom-001-local-git-only.md`: git permissions. The agent may fetch, pull, push, and run `gh pr create`. Only the human commits to `main` or merges into it. Commit after every artifact.
- `custom-002-prefer-subagent-decomposition.md`: split long tasks into parallel subagents, or state why a task cannot split.
- `custom-004-ship-push-and-raise-pr.md`: ship pushes and raises the PR, and never merges into `main`.
- `custom-006-standing-setup-refresh-approval.md`: the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator` needs no further approval.

## Confirmation
Human confirmed this design before proceeding: draft-accepted (initiative) // Date and Time confirmed: 06 Dec 2026 @ 02:22 UTC
