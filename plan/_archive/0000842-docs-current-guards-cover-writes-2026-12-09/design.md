# Design - 0000842-docs-current-guards-cover-writes

## Feature
- Problem: Living docs fall behind the code and delivery runs no docs check. Also, `gate-write` lets a step write into the main working tree through an absolute path.
- Adoption mode: standard-iterative (assumed from its only signal, `plan/_archive/` beside `src/`)
- Feature ID: 0000842-docs-current-guards-cover-writes
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a reader, I see the last feature id and merge date in `docs/about.md`, so that the page shows the current state.
  - US-002: As a maintainer, I get update triggers for the registry and graph docs, so that a `component.yml` change names them.
  - US-003: As a reader, I read the architecture overview as the current state in short sections.
  - US-004: As a coordinator, I get the docs check at I-E Delivery, so that a breach stops the initiative PR.
  - US-005: As a maintainer, I get an archive commit check, so that ship never removes `plan/current/` without an archive.
  - US-006: As a step, I read that every `git add` path is literal.
  - US-007: As a maintainer, I see a docs unit log `RED:` only after a check fails.
  - US-008: As a coordinator, I get a `gate-write` that refuses a step write outside its worktree.
- Acceptance criteria confirmed: 4
- Constraints: edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. The `gate-write` change only narrows.
- Integrations: none

## Architecture Layer
- Latency target: each new suite runs in under 20 seconds
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth. The hook change refuses more writes and allows none that it refuses today. Data classification: public repo text.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node ESM scripts, Bash suites, no new package. Build target local, CI GitHub Actions.
- Lint and format: the prose check and the pack format checks
- Components: `ravintio-zero` holds the scripts, hooks, skills, standards, and suites.
- Data ownership: `ravintio-zero` owns the docs manifests, the docs check, and the hook rules.
- Deployment: none
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: the wanted outcome of each of the nine entries, and a plan list of every write route that the `gate-write` rule covers.
- Out: any change that lets through a write that `gate-write` refuses today.
- Deferred: nothing deferred.

## Assumptions
- A step session carries `RAVINTIO_INITIATIVE_STEP=1` and `RAVINTIO_STEP_TMP` - impact if wrong: the hook cannot tell a step write from a human write. The rule never applies.
- `docs-check.mjs` runs on a reshaped branch with a base ref - impact if wrong: delivery cannot run `ship --base`.

## Risks
- The `gate-write` rule refuses a legitimate step write: likelihood medium, impact medium. The rule allows the worktree, its git folder, and the step temp folder. A suite covers each.
- The docs check word and paragraph rules flag existing docs: likelihood high, impact low. The same step rewrites the overview first.

## Dependencies
- Upstream: `docs-check.mjs`, `version-files.mjs`, `gate-write.mjs`, `block-forced-add.mjs`, `build-log-check.mjs`, the ship skill, the implement skill, and the roadmap standards.
- Downstream: none.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| Docs check, version write, build log check work | ravintio-implement | Scripts with suites through TDD |
| Hook work | ravintio-implement | Hook with suites through TDD |
| Skill, standard, and doc text | ravintio-implement | Text with pin suites |

## Repo Instructions
- Git: fetch, pull, push, and raise PRs without asking. Never commit to `main` or merge into it. Commit after each artifact.
- Subagents: split long work into parallel subagents where the units are independent.
- Ship: push and raise the PR, never merge into `main`.
- Setup refresh: run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking, and only that exact command.

## Confirmation
Human confirmed this design before proceeding: no. The initiative self-confirms it as `draft-accepted (initiative)`. // Date and Time confirmed: 09 Dec 2026 @ 06:15 AM
