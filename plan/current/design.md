# Design - 0000896-prose-check-friction

## Feature
- Problem: The commit hook rejects a record that breaks the prose check, and each rejection costs a rewrite. A long chart fork also breaks the check. The docs check and the prose check split sentences and find passive voice with separate code.
- Adoption mode: standard-iterative (signal: archive beside source)
- Feature ID: 0000896-prose-check-friction
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As the agent, I run the prose check on each new record before its first commit. The commit hook then rejects nothing (0000686, 0000703)
  - US-002: As the agent, I log a long chart fork on a fenced line. Check 9 still reads it and the prose check skips it (0000695)
  - US-003: As the human, I read each chart fork in active voice under 25 words. The build log then commits with no prose finding (0000705)
  - US-004: As the human, I get the same sentence and passive findings from the docs check and the prose check (0000727)
- Acceptance criteria confirmed: 9 (see `feature-brief.md`)
- Constraints: keep each prose rule as strict as today. Share code only. Both trees hold the same file. No skill grows past the cap. No baseline count rises.
- Integrations: none

## Architecture Layer
- Latency target: not applicable
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth change. Data classification: none. No hook gets weaker. The shared function never passes a sentence that either check blocks today.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node `.mjs` scripts and hooks, Markdown, and Bash suites. CI is GitHub Actions. Build target: local.
- Lint and format: none
- Components: `ravintio-zero` pack
- Data ownership: the pack component owns its files. No dataset.
- Deployment: none. The installed copies under `ravintio-zero/` and `.claude/` mirror `src/ravintio-zero/`.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- .claude/

## Scope
- In: a pre-commit prose check line in the phase text. The fenced decision line in the P0 start actions. A fork wording rule in `roadmap-standards.md`. One sentence-length function and one passive function that `prose-rules.mjs` exports and `docs-rules.mjs` imports. Suites in both trees.
- Out: any change that lets a guard or a check pass more than today, any `SKILL.md` growth past the cap, any baseline count that rises.
- Deferred: nothing deferred.

Design choices:
- 0000695 offers two options: name the fenced line, or let check 9 match on a row id. The step takes the fenced line, which widens nothing.
- 0000705 offers two options: a wording rule in Chart, or a prose check that skips a `Decision applied` line. The step takes the wording rule. The chart row bars the skip.
- 0000686 and 0000703 ask for the same change, so the step builds it once.
- 0000727: `docs-rules.mjs` imports the shared functions from `prose-rules.mjs`, which installs beside it. No new module file. The shared passive function builds its pattern from a profile, one per check, so each check keeps what it matched before. A union pattern raised 161 prose baseline counts. The docs check keeps its limit of 20 words in an ordered list item and passes that limit to the shared function.

## Assumptions
- Both modules install together in `hooks/enforcement/` - impact if wrong: `gate-write` fails to load `docs-rules.mjs`. A suite loads both from the installed folder.
- Each profile matches what its check matched before - impact if wrong: a prose baseline count rises. P2 measures the repo before it commits.

## Risks
- A stricter shared passive pattern raises a count in an existing file. Likelihood medium, impact low. P2 measured a union pattern, which raised 161 counts, so the step uses one profile per check.
- A new sentence drops a key term that an `assert_rule` suite pins. Likelihood low, impact low. The pinning suites catch it in P2.
- A phase skill passes the line cap. Likelihood low, impact low. The skill files total 1636 lines against 1720, and the text goes in references first.

## Dependencies
- Upstream: none
- Downstream: later steps follow the new pre-commit rule
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - pre-commit prose check (0000686, 0000703) | ravintio-implement | A text edit in five phase files with a pinning suite |
| REQ-002 - fenced decision line (0000695) | ravintio-implement | A text edit with a suite that runs check 9 and the prose check |
| REQ-003 - fork wording rule (0000705) | ravintio-implement | A standards edit with a pinning suite |
| REQ-004 - one sentence rule (0000727) | ravintio-implement | A code change in two hook modules with a fixture suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no asking. Work on a `feat/` branch. Never commit to `main` or merge into `main`.
- Commit granularly and continuously.
- Prefer subagent decomposition for long tasks.
- Standing approval for the setup refresh: only the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator`.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 15 Dec 2026 @ 07:21 PM local
