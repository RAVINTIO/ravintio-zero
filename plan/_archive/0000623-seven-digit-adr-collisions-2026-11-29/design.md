# Design - 0000623-seven-digit-adr-collisions

## Feature
- Problem: `id-collisions.mjs` matches ADR files with four digits only. A repo that names ADRs with seven digits, such as `docs/adr/0000003-registry-owns-sessions-file.md`, gets no collision fix. The coordinator then renumbers the files by hand.
- Adoption mode: standard-iterative (signal: `plan/_archive/` beside `src/`)
- Feature ID: 0000623-seven-digit-adr-collisions
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: light, with the initiative self-confirmation of I-C Run
- Version: last known 0.167.0, bump minor, planned 0.168.0. The merge queue sets the released version.
- Backlog entries: 0000600 comes from the step row. The step pulls it in.

## Product Layer
- User stories:
  - US-001: As the coordinator, I want the collision module to renumber seven-digit ADRs, so that I do not rename files by hand.
- Acceptance criteria confirmed: 3
  - AC-001: Two branches each add a seven-digit ADR with the same number. The module renames the PR file to the next free seven-digit id. It also fixes the heading, title, links, and index row that the PR wrote.
  - AC-002: The renamed file keeps the width of its old number. A four-digit ADR still gets a four-digit id.
  - AC-003: A repo with no collision, and the existing four-digit cases, behave as before.
- Constraints: A pack edit lands in `src/ravintio-zero/` and `ravintio-zero/` together. A new test goes in both test trees. Every sentence follows `ravintio-zero/standards/writing-standards.md`. Every git call keeps taking an argument array.
- Integrations: `git`

## Architecture Layer
- Latency target: not applicable, the module runs once per merge
- Availability target: not applicable
- Scalability target: not applicable
- Security: no auth change. The module treats file text as data and builds no shell command. Data classification: none.
- Data privacy: no regulated data
- Observability: standard defaults, the module returns one record per change
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node 20 script (`id-collisions.mjs`), Bash regression test, Markdown standards, GitHub Actions CI. Build target: none.
- Components: `ravintio-zero`, the pack that holds the module and its tests
- Data ownership: `ravintio-zero` owns the script and tests
- Deployment: pack files in the repo, no runtime
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/

## Scope
- In:
  - Accept four to seven digits in the ADR file pattern (0000600).
  - Keep the width of the existing number when the module renames a file.
  - Regression test for seven-digit and mixed-width ADRs in both test trees.
- Out: the backlog entry id pattern, which already holds seven digits, and any change to `shared-files.mjs`.
- Deferred: none

## Assumptions
- A consumer's `docs/adr/.next-id` holds the same width as its ADR ids, or is absent. Impact if wrong: the module raises the counter with the wider of the two widths.
- A title line reads `title: "ADR 3: ..."` or `title: "ADR 0000003: ..."`. Impact if wrong: the title keeps its old number and a reviewer sees it in the diff.

## Risks
- A four-to-seven digit pattern also matches a date-like file name in `docs/adr/`. Likelihood low, impact low. The pattern needs a hyphen and `.md` after the digits.
- A suite pins the old pattern text. Likelihood low, impact low. The step updates the pin and logs a `Pin update:` or `Rework:` line.

## Dependencies
- Upstream: step 3 (merged)
- Downstream: none
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - seven-digit-adr-collisions | ravintio-implement | Script change with one regression test |

## Repo Instructions
Four files in `ravintio-overrides/instructions/` apply: local git only, prefer subagent decomposition, ship pushes and raises the PR, and standing setup refresh approval.

## Confirmation
Human confirmed this design before proceeding: yes (draft-accepted (initiative)) // Date and Time confirmed: 29 Nov 2026 @ 09:40 p.m. GMT
