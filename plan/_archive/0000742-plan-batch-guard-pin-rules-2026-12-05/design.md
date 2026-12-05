---
title: "Design - 0000742-plan-batch-guard-pin-rules"
summary: "Confirmed design for three plan rules on batches, guard bypasses, and pins."
---
# Design - 0000742-plan-batch-guard-pin-rules

## Feature
- Problem: The plan skill lacks three rules, so a pack maintainer meets rework at P3, P4, or a live run.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000742-plan-batch-guard-pin-rules
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: light, with the initiative self-confirmation of I-C Run
- Version: last known 0.194.0, bump minor, planned 0.195.0. The merge queue sets the released version.
- Source: backlog entries 0000681, 0000701, and 0000721, pulled in by the step row.

## Product Layer
- User stories:
  - US-001: As a pack maintainer, I want inline units that share a batch planned as one unit, so that ship does not block.
  - US-002: As a pack maintainer, I want a guard requirement to list its bypass forms, so that P3 finds no unlisted form.
  - US-003: As a pack maintainer, I want each new pin compared with its target server, so that no live run rejects it.
- Acceptance criteria confirmed: 3
  - AC-001: A plan rule lists units as one unit if they share a batch and run inline.
  - AC-002: A plan rule asks each requirement that changes a guard or hook for a list of bypass forms. Each form gets one acceptance criterion. The requirement template names parentheses, `case` patterns, redirects, and brace groups.
  - AC-003: A plan rule records, for each new dependency, the latest release from the registry and the server version it supports. It compares that version with the server the project installs. A pin below the latest release states its reason.
- Constraints:
  - A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees.
  - All `SKILL.md` files together stay at 1720 lines or fewer.
  - A requirement holds three acceptance criteria at most. A longer bypass list splits the requirement.
  - The pin rule never allows an older major. `_version-policy.md` stays the authority.
  - Every sentence follows `ravintio-zero/standards/writing-standards.md`.
- Integrations: none

## Architecture Layer
- Latency target: not applicable, text change
- Availability target: not applicable, text change
- Scalability target: the plan `SKILL.md` grows by one line
- Security: no auth, no authorisation change. No guard or hook changes. Data classification: none.
- Data privacy: no regulated data
- Observability: standard defaults
- Cost boundary: not constrained

## Engineering Layer
- Stack: Markdown skill and template text, Bash regression tests, Node 20 scripts, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds the plan skill, the templates, and the tests
- Data ownership: `ravintio-zero` owns the skill files, the templates, and the tests. No other component writes them.
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In: a new reference `ravintio-plan/references/plan-rules.md` with the three rules, and one Pack Index row. A bypass forms section in `requirement.template.md`. One regression suite in each test tree.
- Out: a `consistency-check.mjs` warning for inline units, a hook change, and a change to `_version-policy.md`.
- Deferred: nothing deferred.

## Assumptions
- A plan reads a reference that the Pack Index names. Impact if wrong: the plan skips the three rules.

## Risks
- The skill text total reaches its cap after a parallel step merges. Likelihood medium, impact low. CI fails and the step moves text.
- A new sentence breaks the prose or wording checks. Likelihood low, impact low. The step runs those checks.

## Dependencies
- Upstream: none
- Downstream: steps 10 and 13 read plan units and build log lines
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - inline-batch-one-unit | ravintio-implement | Text edit with a regression suite |
| REQ-002 - guard-bypass-list | ravintio-implement | Skill and template text |
| REQ-003 - pin-server-check | ravintio-implement | Skill text |

## Repo Instructions
Four files in `ravintio-overrides/instructions/` apply:
- local git permissions
- prefer subagent decomposition
- ship pushes and raises the PR
- standing setup refresh approval

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 5 Dec 2026 @ 5:38 a.m. local
