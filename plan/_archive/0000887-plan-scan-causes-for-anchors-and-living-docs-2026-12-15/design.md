# Design - 0000887-plan-scan-causes-for-anchors-and-living-docs

## Feature
- Problem: The plan scan misses suites that a P2 full run later finds, for anchors, sections, test files, git readers, and living docs.
- Adoption mode: standard-iterative (signal: archive beside source)
- Feature ID: 0000887-plan-scan-causes-for-anchors-and-living-docs
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)

## Product Layer
- User stories:
  - US-001: As a plan author, I read where a new anchor goes, so that it does not split the rule above it (0000757)
  - US-002: As a plan author, I grep for suites that read the enclosing rule, so that I see failures early (0000849)
  - US-003: As a plan author, I add a test with an embedded bare repository, so that repo config stays untrusted (0000762)
  - US-004: As a plan author, I grep for `orch_section` and for suites that count rows, so that I list every reader (0000768)
  - US-005: As a plan author, I list the step log guard suite for a new test file, so that names do not clash (0000783)
  - US-006: As a plan author, I grep the tests for each edited file under `docs/`, so that shape suites show up early (0000784)
- Acceptance criteria confirmed: 7 (see `feature-brief.md`)
- Constraints: the scan keeps 25 non-blank lines. Every existing `assert_rule` pin on the reference file keeps passing. Both trees hold the same file.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, a text change
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth change. Data classification: none. Entry 0000762 adds advice for plans that handle untrusted repo config.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown and Bash suites. CI is GitHub Actions. Build target: local.
- Lint and format: none
- Components: `ravintio-zero` pack, which holds the plan skill and its `references/test-impact-causes.md`
- Data ownership: the pack component owns its files. No dataset.
- Deployment: none. The installed copy under `ravintio-zero/` mirrors `src/ravintio-zero/`.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/

## Scope
- In: extend five existing cause bullets in `test-impact-causes.md`, in both trees. Add one suite that pins the six changes, in both trees.
- Out: a higher scan cap, a new anchored bullet, any `SKILL.md` edit.
- Deferred: nothing deferred.

Design choice for entry 0000784: the entry asks for a higher scan cap and a new `Living doc edit` cause. The chart decision row says to take the option that widens nothing. The scan already holds 25 lines, so each new cause becomes a bold sub-label inside an existing bullet, as `piv-cause-new-test-file` does. The cap stays at 25.

Placement of each change:
- 0000757 and 0000849: `piv-cause-anchor-edit`.
- 0000768: `piv-cause-reference-edit`.
- 0000783: `piv-cause-new-test-file`.
- 0000762: `piv-cause-diff-reader`, as the sub-label `Git in a caller's repo`.
- 0000784: `piv-cause-fixture-pinned`, as the sub-label `Living doc edit`.

## Assumptions
- A sub-label inside an existing bullet adds no line - impact if wrong: the scan passes 25 lines and `test-0000567` fails.
- The named suites exist under their current names - impact if wrong: a pin cites a missing file.

## Risks
- A new sentence drops a key term that an existing `assert_rule` suite pins. Likelihood low, impact low. The 13 pinning suites catch it in P2.
- A long bullet fails the pack wording tests. Likelihood medium, impact low. Keep sentences under 25 words.

## Dependencies
- Upstream: none
- Downstream: plans of later steps read the new causes
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - anchor edit causes (0000757, 0000849) | ravintio-implement | A text edit with a pinning suite |
| REQ-002 - reference edit cause (0000768) | ravintio-implement | Same file, same suite |
| REQ-003 - new test file cause (0000783) | ravintio-implement | Same file, same suite |
| REQ-004 - git in a caller's repo (0000762) | ravintio-implement | Same file, same suite |
| REQ-005 - living doc edit (0000784) | ravintio-implement | Same file, same suite |

## Repo Instructions
- Git permissions: fetch, pull, push, and `gh pr create` need no asking. Work on a `feat/` branch. Never commit to `main` or merge into `main`.
- Commit granularly and continuously.
- Prefer subagent decomposition for long tasks.
- Ship pushes and raises the PR and never merges into `main`.
- Standing approval for the setup refresh: only the exact command `ravintio-zero/setup.sh claude-code --strict-orchestrator`.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 15 Dec 2026 @ 03:20 AM local
