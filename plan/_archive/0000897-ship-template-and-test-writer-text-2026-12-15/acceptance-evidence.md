---
title: "Acceptance Evidence - Ship, template, and test writer text"
summary: "Results, counts, and file cites that the ship phase copies into the PR description."
status: "active"
version: "0.1.0"
---
# Acceptance Evidence - Ship, template, and test writer text

**Feature:** 0000897-ship-template-and-test-writer-text

## Results

- Self-correction cycles: 0.
- Baseline on the base commit: 671 feature suites and 19 regression suites passed.
- Full suite on the branch head in a clean clone: 674 feature suites and 19 regression suites passed.
- Three new suites cover the six requirements.

## Security

No critical or high finding, and one accepted low finding. See `plan/current/security-report.md`.

## Execution evidence

- `gate-write` allowed a listed component manifest and blocked an unlisted file.
- In a scratch repository, `git rm` refused a staged change and passed after a commit.
- `src/ravintio-zero/skills/ravintio-implement/references/implement-docs.md:38` and `src/ravintio-zero/skills/ravintio-ship/references/ship-steps.md:9` name different paths.
- No criterion is `not-verifiable`. No run observed an agent that follows the new text.

## Docs edit pass

2 changed docs, 1 cycle, and a final `prose-check.mjs` exit code of 0.
