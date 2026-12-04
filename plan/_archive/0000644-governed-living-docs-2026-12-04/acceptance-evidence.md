---
title: "Acceptance evidence - 0000644-governed-living-docs"
summary: "Checks, security findings, and execution evidence for the PR."
---
# Acceptance evidence - 0000644-governed-living-docs

## Checks

- Full suite in a clean clone: 587 feature suites and 19 regression suites passed, with no failure. The baseline run also passed.
- After that run, only `docs/architecture-overview.md`, the changelog, and plan records changed. The docs edit pass ran 11 suites that read the overview, and all passed. CI runs the full suite again.
- Prose check, prose baseline, installed copy, pack facts, backlog index, self-description, consistency, and docs check: all exit 0.
- `docs-check.mjs ship` against the initiative branch: exit 0.
- Self-correction cycles in P3: 0.

## Security

No critical or high finding stays open. The P2 code review found 2 high, 3 medium, and 1 low issue, plus 2 smaller ones, and the step fixed each with a test. Two low risks stay open: a branch can weaken its own manifest (backlog entry 0000725), and a code span can hide a history marker (ADR-0378).

## Execution

In a scratch consumer repo, `setup.sh` and `setup.ps1` wrote the manifests. `gate-write` refused a doc with no manifest. The check failed a long step and a stamp. Ship failed a stale doc. No live agent run followed the new skill text.

## Docs edit pass

One cycle. It edited `docs/architecture-overview.md` and the changelog. The final `prose-check.mjs` run exited 0.

## Search evidence

`command -v pwsh` found `/opt/homebrew/bin/pwsh`. No report names a missing program.
