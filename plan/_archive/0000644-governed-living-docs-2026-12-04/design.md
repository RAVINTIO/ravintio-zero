# Design - 0000644-governed-living-docs

## Feature
- Problem: Nothing limits what a file in `docs/` holds, so agents add change records, out-of-scope text, and long prose.
- Adoption mode: standard-iterative (signal: `plan/_archive/` holds prior runs and `docs/about.md` names version 0.187.0)
- Feature ID: 0000644-governed-living-docs
- Discovery: see `plan/current/discovery.md` (raw discovery findings. Do not embed them here. This document records confirmed decisions only)
- Track: full
- Version: 0.187.0 to 0.188.0 (minor, the queue sets it at merge)
- Decisions: ADRs stay in `docs/adr/` under one manifest of type `decision record`. The manifest format is a strict YAML subset with no package. A doc that cannot meet the limits splits into more docs. Two queue items add work: a backlog entry for the evaluation runner, and a latest-release version rule.

## Product Layer
- User stories:
  - US-001: As a maintainer, I give each doc one manifest, so that a check fails a doc outside its scope.
  - US-002: As a maintainer, I rely on the check to fail history markers, change words, and long or passive sentences.
  - US-003: As a maintainer, I rely on the write hook to refuse a doc that has no manifest.
  - US-004: As a maintainer, I rely on ship to fail a run that leaves a triggered doc unchanged or rewrites an ADR.
  - US-005: As a consumer, I run setup and get the manifests, the hook, and the check.
  - US-006: As an agent, I read the manifest before a doc edit, as the implement and ship skills tell me.
  - US-007: As a maintainer, I read living docs that all pass the check.
  - US-008: As a maintainer, I get the latest stable release of each dependency a step chooses (queue item `favour-latest-releases`).
- Acceptance criteria confirmed: 8 stories, at most 3 criteria each
- Constraints: Node.js built-ins only. No new package. The `gate-write` change only narrows the guard.
- Integrations: none

## Architecture Layer
- Latency target: `docs-check.mjs check` ends in under 10 seconds on this repo.
- Availability target: deferred - recorded in scope
- Scalability target: deferred - recorded in scope
- Security: no auth surface. The check treats doc and manifest text as data and never runs it. Data classification: none regulated.
- Data privacy: no regulated data
- Observability: standard defaults. The check prints one line per breach with file, line, and rule.
- Cost boundary: not constrained

## Engineering Layer
- Stack: Node.js ES modules, Bash tests, PowerShell setup script.
- Components: `ravintio-zero` (one component). It gains `hooks/enforcement/docs-rules.mjs` (manifest parser and rules) and `scripts/docs-check.mjs` (check, ship, init).
- Data ownership: `docs-rules.mjs` owns the manifest format. Each manifest owns the scope of its doc.
- Deployment: pack files in `src/ravintio-zero/`, mirrored to `ravintio-zero/`.
- API versioning: not applicable

## Component Paths
- src/ravintio-zero/
- ravintio-zero/
- docs/
- plan/
- .github/workflows/

## Rules the check applies
- Enforcement is on only when `docs/manifest/manifest.schema.json` exists.
- A manifest sits at `docs/manifest/{path under docs}.yml`. `docs/manifest/adr.yml` governs the whole `docs/adr/` folder.
- Files under `docs/manifest/` need no manifest.
- The check skips frontmatter, fenced code, HTML comments, code spans, link targets, and the text of a link into `adr/`. These hold literal values and ADR titles.
- A manifest with `mode: starter` reports breaches as warnings. Setup writes this mode for an existing consumer doc, so an upgrade does not fail consumer CI.
- STE approved-word lists are out of scope. The check covers sentence length and passive voice.

## Write hook
- `gate-write.mjs` refuses a write to a `docs/` file with no manifest, and names the missing manifest path. It needs no new wiring on any tool.

## Scope
- In: US-001 to US-008, and the backlog entry from queue item `eval-run-ignores-source-plan`.
- Out: an approved-word dictionary. A build of the evaluation runner fix. Component docs under `src/*/docs/`.
- Deferred: nothing deferred.

## Assumptions
- A passive-voice pattern (a form of "be" plus a participle) is close enough - impact if wrong: false breaches that an author must reword, or misses.

## Risks
- The rewrite of two long docs loses a fact. Likelihood medium, impact medium. Test pins on doc text catch part of it, and a P3 review compares the old and new text.
- Many tests pin text in `docs/`. Likelihood high, impact low. The step updates each pin.
- The hook blocks a valid write. Likelihood low, impact medium. It acts only after setup creates the schema file.

## Dependencies
- Upstream: steps 1 to 30 (merged).
- Downstream: step 32 adds a doc, and it needs a manifest.
- Approved dependencies: none

## Active Skills
None

## Skill Map
| Requirement | Best-fit Skill | Rationale |
|-------------|----------------|-----------|
| REQ-001 - manifests and structure check | ravintio-implement | script with a test |
| REQ-002 - history and sentence rules | ravintio-implement | script with a test |
| REQ-003 - write hook | ravintio-implement | hook change with a test |
| REQ-004 - ship checks | ravintio-implement | script with a test |
| REQ-005 - setup, pre-commit, and CI | ravintio-implement | setup change with a test |
| REQ-006 - skills and templates | ravintio-implement | skill text with a test |
| REQ-007 - existing docs pass | ravintio-implement | docs rewrite with a test |
| REQ-008 - latest-release rule | ravintio-implement | standard and skill text with a test |

## Repo Instructions
- `custom-001-local-git-only.md`: push and open PRs. Never commit to `main` or merge into it.
- `custom-002-prefer-subagent-decomposition.md`: split independent units across subagents.
- `custom-004-ship-push-and-raise-pr.md`: ship pushes and raises the PR.
- `custom-006-standing-setup-refresh-approval.md`: standing approval for one exact setup command.

## Confirmation
Self-confirmed (draft-accepted (initiative)) // Date and Time confirmed: 04 Dec 2026 @ 05:20 AM UTC
