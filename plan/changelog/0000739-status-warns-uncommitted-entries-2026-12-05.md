---
title: "Iteration Log - 0000739-status-warns-uncommitted-entries"
summary: "The status view warns about uncommitted backlog entries, and a helper renumbers the ones that clash."
status: "active"
version: "0.1.0"
---
# Changelog (0000739-status-warns-uncommitted-entries, 05 Dec 2026)

**Feature:** The status script warns about uncommitted entries
**Version:** set by the merge queue at merge
**PR:** pending

## What changed

- `initiative-status.mjs` prints one warning line for each folder under `plan/backlog/` that git tracks no file in.
- If the folder's id is at or below `.next-id` on the initiative branch, the line says so.
- A new script, `backlog-uncommitted.mjs`, prints a renumber plan. With `--apply`, it renumbers the clashing entries and rewrites old ids in uncommitted entries.
- One delivery rule and one status rule in `roadmap-standards.md`
- A new suite, `test-0000739-req-001-002-uncommitted-entries.sh`, in both pack trees
- ADR-0385
- Updates to `docs/architecture-overview.md`, `docs/how-zero-works.md`, `docs/decisions-index.md`, and `component.yml`

## Why

Sixteen backlog entries sat uncommitted during initiative 0000613, and each id clashed with a merged entry. Backlog entry 0000732 reported the fault.

## Deviations

- One unit ran both the green and refactor phases of REQ-002.
- The run filed the REQ-001 improvement finding as backlog 0000775 and did not apply it.

## Validation results

- The new suite covers both requirements.
- 131 suites that read a touched file passed in a clean clone. CI runs the full suite.
- The run verified all six acceptance criteria by running both scripts on a fixture repo.
- The security review found no Critical or High fault. Backlog 0000777 holds the open findings.

## Skipped phases

None.
