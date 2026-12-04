---
title: "Feature Brief - Governed living docs with doc manifests"
summary: "Each file in docs/ has a manifest that fixes its scope and rules, and checks enforce it."
status: "approved"
version: "0.1.0"
---
# Feature Brief - Governed living docs with doc manifests

**Feature ID:** 0000644-governed-living-docs

## Business Goal

The `docs/` folder describes the solution as it is now. Agents add change records, out-of-scope text, and long prose to it. A manifest for each doc and a mechanical check stop that, in this repo and in each consumer repo.

## Features

| Feature | User Stories | Priority | Wave |
|---------|-------------|----------|------|
| Manifests and structure check | US-001 | must-have | 1 |
| History and sentence rules | US-002 | must-have | 1 |
| Write hook | US-003 | must-have | 1 |
| Ship checks | US-004 | must-have | 1 |
| Consumer install | US-005 | must-have | 1 |
| Skill rules | US-006 | must-have | 1 |
| Existing docs pass | US-007 | must-have | 1 |
| Latest-release rule | US-008 | must-have | 1 |

## Scope Boundaries

### In Scope
- The manifests, the check, the hook, setup, CI, skills, templates, and the rewrite of the existing docs.
- Two queue items.

### Out of Scope
- An approved-word dictionary.
- A build of the evaluation runner fix.

### Deferred
- Nothing deferred.

## Scenario Paths

**Happy path:** An agent reads the manifest, edits the doc inside its scope, and the check passes at commit, in CI, and at ship.

**First-run path:** Setup writes the schema, the README, and a starter manifest for each existing doc. Starter docs only warn.

**Error / sad path:** A doc with no manifest, or a breach, fails with the file, the line, and the rule.

**Cross-session continuity:** All state is in tracked files, so a resumed run reads the same manifests.

## Acceptance Criteria

- [ ] A doc with no manifest fails the write hook and the check.
- [ ] Every doc in `docs/` passes the check at the end of the step.
- [ ] A run that changes a hook and leaves a doc that names hooks unchanged fails ship.
