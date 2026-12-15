---
title: "Feature Brief - Docs pass and validate order"
summary: "P2 runs the docs edit pass before the full suite, P3 runs the security review first, and the suite reuse check closes four gaps."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Docs pass and validate order

**Feature ID:** 0000894-docs-pass-and-validate-order

Pulled in from backlog entries 0000793, 0000814, 0000785, 0000773, and 0000776.

## Business Goal

A step pays for a second full suite run when a P3 docs edit or a security fix changes a file after the P2 run. Each extra run takes 30 to 50 minutes. This feature orders the work so P3 can reuse the P2 run, and it closes four gaps in the reuse check.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Docs pass before the P2 suite | As a step agent, I run the docs edit pass over my changed docs before the P2 full suite, so that P3 reuses that run. | must-have | 1 |
| Doc suites in the docs pass | As a step agent, I run `docs-check.mjs check` and each suite that reads an edited doc before the full suite, so that a doc edit never fails the full run. | must-have | 1 |
| Security review before the P3 suite | As a step agent, I run the security review and its fixes before the P3 full suite, so that the suite runs on the final commit. | must-have | 1 |
| Suite reuse gaps | As a step agent, I rely on `suite-reuse.mjs` to refuse a run it cannot trust, so that P3 never reuses a stale or forged run. | should-have | 1 |

## Waves

One wave.

## Target Architecture

### Components

| Component | Type | New or Existing | Responsibility |
|-----------|------|-----------------|---------------|
| ravintio-zero | component-pack | existing | The pipeline skills, scripts, and suites |

### Data Ownership

| Data Store | Owner Component | Shared With |
|------------|----------------|-------------|
| Skills, scripts, and suites | ravintio-zero | none |

### Integration Points

None.

## Stack

| Concern | Decision |
|---------|----------|
| Language | Node.js scripts, bash suites |
| Testing | `ravintio-zero/tests/run-tests.sh` |
| CI | GitHub Actions |
| Build target | local |

## Scope Boundaries

### In Scope
- The `ravintio-implement` and `ravintio-validate-and-accept` skill text and references.
- `suite-reuse.mjs` and the callers' command form.
- A suite for each change.

### Out of Scope
- Any widening of a guard or a check.
- The prose check rules.

### Deferred
- Nothing deferred.

## Non-Functional Requirements

| NFR | Target | Measurement |
|-----|--------|-------------|
| Skill size | Both skills stay under the 1720-line total cap | Line count |

## Constraints and Assumptions

### Constraints
- Edit `src/ravintio-zero/` and mirror each change to `ravintio-zero/`.
- Free skill lines before adding any past the cap.

### Assumptions
- None.

## Scenario Paths

**Happy path:** A step edits docs in P2, runs the docs edit pass, then the full suite. P3 runs the security review, finds the tree unchanged, and reuses the P2 run.

> `suite-reuse.mjs check` prints `reuse: {sha}` and P3 skips the full run.

**First-run path:** A step with no changed user-facing docs skips the pass and runs the suite as before.

> The pass names no docs and exits 0.

**Error / sad path:** The security review needs a fix. The fix moves a file, `suite-reuse.mjs` prints `run:`, and P3 runs the full suite once on the final commit.

> One full run on the final commit.

**Cross-session continuity:** A session that stops after the P2 docs pass resumes from the build log. The log holds the pass result and `Suite output:` line.

> The next session reads those lines and repeats no work.

## Acceptance Criteria

- [ ] The implement skill directs the docs edit pass, `docs-check.mjs check`, and each suite that reads an edited doc to run before the P2 full suite.
- [ ] The validate skill runs the docs edit pass before it checks suite reuse. That pass also runs `docs-check.mjs check` and each suite that reads an edited doc.
- [ ] The validate skill runs the security review and its fixes before it starts the P3 full suite, in the standard and fast batches.
- [ ] `suite-reuse.mjs` refuses a run when the runner skill tree changed, reads only the final summary block, and ignores local git settings that hide a file.
- [ ] The implement and validate skills pass the suite command to `sh -c` with no outer expansion.
- [ ] Each case above has a failing-then-passing suite test.
