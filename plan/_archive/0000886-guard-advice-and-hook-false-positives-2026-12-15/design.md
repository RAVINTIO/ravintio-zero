# Design - 0000886-guard-advice-and-hook-false-positives

## Feature
- Problem: The shell guard advice can read as a way round a guard. Units have no supported scratch repo route. The baseline output can hit `gate-write` before a design exists. `block-forced-add` also blocks a `gh` call that only quotes `git add`.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `src/` holds source)
- Feature ID: 0000886-guard-advice-and-hook-false-positives
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a coordinator, I read that a script never runs a blocked action, so that no script becomes a way round a guard.
  - US-002: As a dispatched unit, I build a scratch repo through a helper in the suite scratch folder, so that no probe trips `block-forced-add`.
  - US-003: As a step session, I write the baseline output in `$TMPDIR`, so that `gate-write` does not block it before the design exists.
  - US-004: As a step session, I raise a PR whose title names `git add`, so that the guard passes a call that runs none.
- Acceptance criteria confirmed: 4
- Constraints: Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. Never raise the skill line cap. No change widens a guard.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth change. Data classification: public pack text. The forced-add guard keeps blocking every real `git add` or `git stage` segment with a variable or a force flag, and every `sh -c` and `eval` form.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: markdown standards and skills, bash suites and helper, Node hooks. Build target: local.
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`, `node ravintio-zero/scripts/pack-facts.mjs --check`, `node ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`, the one pack component
- Data ownership: `ravintio-zero` owns the hook, standards, helper, and tests
- Deployment: none, the pack ships as files
- API versioning: not applicable

## Component Paths
<!-- List every folder the plan writes. gate-write blocks writes outside this list. -->
- src/ravintio-zero/
- ravintio-zero/
- .claude/
- plan/
- docs/

## Scope
- In: Narrow `rm-shell-guards`. Add `scratch-repo.sh` and name it in the dispatch template. Name a `$TMPDIR` folder for the baseline output in start action 4. Make `block-forced-add` skip quoted text in a `gh pr` or `gh issue` call whose quotes hold no command substitution. Suites for each.
- Out: A `gate-write` allowance for `RAVINTIO_STEP_TMP` before a design. Any change to `sh -c`, `eval`, or real `git add` handling. A helper that touches the real repo.
- Deferred: Nothing deferred.

## Assumptions
- Reference files hold new rule text, so skill files stay under the cap. Impact if wrong: the step frees lines in the same skill first.
- A `gh pr` or `gh issue` call runs no `git` through its quoted arguments. Impact if wrong: a command substitution in a quote still blocks, because the hook keeps a quote that holds `$(` or a backtick.

## Risks
- A suite pins `rm-shell-guards` or start action text. Likelihood medium, impact low. The step updates the pin and logs it.
- The quote skip lets a form through that the guard blocked. Likelihood low, impact medium. The skip covers only `gh pr` and `gh issue` as the first words, and a suite pins `sh -c`, `eval`, and a substitution as still blocked.

## Dependencies
- Upstream: step 1 (headroom), merged
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - shell guard advice | ravintio-implement | Markdown change with a suite |
| REQ-002 - scratch repo helper | ravintio-implement | Helper and dispatch text with a suite |
| REQ-003 - baseline output folder | ravintio-implement | Markdown change with a suite |
| REQ-004 - quoted text in a gh call | ravintio-implement | Hook change with a suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no prompt. Merging into `main` and committing to `main` stay human-only.
- Commit granularly: each artifact is its own commit.
- Prefer subagent decomposition for independent units.
- Ship: push and raise the PR and never merge into `main`.
- Setup refresh: run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 15 Dec 2026 @ 1:02 p.m. GMT
