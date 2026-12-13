# Design - 0000885-refused-writes-and-strict-mode

## Feature
- Problem: A subagent can write past a refusal that stopped its step. The strict banner also gives no cause when a task notification fires it mid-run.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `src/` holds source)
- Feature ID: 0000885-refused-writes-and-strict-mode
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a step session, I read the open stops before I start a subagent, so that no subagent works for a stopped step.
  - US-002: As a pack maintainer, I read that a refusal covers every route to a write, so that no agent takes a second route.
  - US-003: As a planner, I list the heredoc, `tee`, and redirect forms for a `gate-write` change, so that each form gets a criterion.
  - US-004: As a step session, I read why the strict banner fired. I also read what the ack write changes, so that I keep a saved suite run.
- Acceptance criteria confirmed: 5
- Constraints: Edit `src/ravintio-zero/` and mirror to `ravintio-zero/`. Never raise the skill line cap. No change widens a guard or adds a quiet path.
- Integrations: none

## Architecture Layer
- Latency target: deferred - recorded in scope
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth change. Data classification: public pack text. The strict banner keeps printing for an unacked session.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: markdown standards and skills, bash test suites, Node hooks. Build target: local.
- Lint and format: `node ravintio-zero/scripts/prose-check.mjs check`, `node ravintio-zero/scripts/pack-facts.mjs --check`, `node ravintio-zero/scripts/sync-installed.mjs --check`
- Components: `ravintio-zero`, the one pack component
- Data ownership: `ravintio-zero` owns the hook, standards, skill text, and tests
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
- In: Open-stop check in the dispatch standards and the orchestrator subagent text. Heredoc, `tee`, and redirect routes in `hook-enforcement.md`. The same forms in `plan-guard-bypass-separators`. A clearer strict banner in `check-orchestrator-presence.mjs`. Suites for each. Close 0000769 as built.
- Out: Any quiet path in `strict-mode`. A change to `clean-clone-test.mjs` or to the ack skip in `suite-reuse.mjs`. A new `gate-write` block on `/tmp`.
- Deferred: A hard block on a `/tmp` heredoc write in a step session. It changes the allowed folders and needs its own review.

## Assumptions
- Reference files hold the new rule text, so skill files stay under the cap. Impact if wrong: the step frees lines in the same skill first.
- The banner is advisory text on a hook that exits 0. A text change cannot block a session. Impact if wrong: a suite catches it.

## Risks
- A suite pins banner text. Likelihood medium, impact low. The step updates the pin and logs it.
- The new rule text lands in a skill near the cap. Likelihood low, impact low. The step uses `references/`.

## Dependencies
- Upstream: step 1 (headroom), merged
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - open-stop check in subagent prompts | ravintio-implement | Markdown change with a suite |
| REQ-002 - refusal covers every route | ravintio-implement | Markdown change with a suite |
| REQ-003 - bypass forms in the plan rule | ravintio-implement | Markdown change with a suite |
| REQ-004 - clearer strict banner | ravintio-implement | Hook text change with a suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no prompt. Merging into `main` and committing to `main` stay human-only.
- Commit granularly: each artifact is its own commit.
- Prefer subagent decomposition for independent units.
- Ship: push and raise the PR and never merge into `main`.
- Setup refresh: run `ravintio-zero/setup.sh claude-code --strict-orchestrator` without asking.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 13 Dec 2026 @ 12:46 p.m. GMT
