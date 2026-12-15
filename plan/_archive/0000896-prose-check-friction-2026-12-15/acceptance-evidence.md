---
title: "Acceptance Evidence - Prose check friction"
summary: "Results, counts, and file cites that the ship phase copies into the PR description."
status: "active"
version: "0.1.0"
---
# Acceptance Evidence - Prose check friction

**Feature:** 0000896-prose-check-friction

## Results

- Self-correction cycles: 1. Four suites pinned the plan skill at 213 lines, so the step moved the plan sentence onto the last line of `src/ravintio-zero/skills/ravintio-plan/SKILL.md`.
- Affected suites: 176 ran, and the four that failed first now pass.
- Baseline on the base commit: 668 feature suites and 19 regression suites passed. It took 35 minutes.
- Full suite on the branch head: CI runs it, as the chart decision row says.
- `prose-check.mjs check` and `prose-check.mjs diff --base origin/initiative/0000876-full-open-backlog` exit 0, so no baseline count rises.
- `docs-check.mjs check`, `docs-check.mjs ship`, `pack-facts.mjs --check`, `sync-installed.mjs --check`, and `consistency-check.mjs` pass.

## Security

No critical or high finding. See `plan/current/security-report.md`.

## Execution evidence

- `src/ravintio-zero/hooks/enforcement/prose-rules.mjs:227` exports the shared functions. `docs-rules.mjs:8` imports them.
- `src/ravintio-zero/tests/test-0000896-req-004-005-shared-rules.sh` shows both checks agree on the shared forms. It shows the docs check keeps its extra forms.
- No criterion is `not-verifiable`.

## Docs edit pass

6 changed docs, 1 cycle, and a final `prose-check.mjs` exit code of 0.
