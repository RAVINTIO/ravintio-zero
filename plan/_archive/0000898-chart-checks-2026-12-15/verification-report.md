---
title: "Verification Report - 0000898-chart-checks"
summary: "How each acceptance criterion was run and what the run showed."
---
# Verification Report - 0000898-chart-checks

The target is a set of standards rules. The agent ran the pinning suite and read each rule through the suite's `rule_text` helper.

## Criteria

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1: path check text | Ran `test-0000898-req-001-004-chart-checks.sh` | verified | The suite asserts `rm-decisions-path-check` holds the file path, the open, the cited content, and the recorded match. It exits 0. |
| REQ-002 AC-1: binding check text | Same suite | verified | `rm-chart-binding-check` holds the key, shortcut, flag, or command name, the grep, each clash, and the name pick. |
| REQ-003 AC-1: module check text | Same suite | verified | `rm-dependency-module-check` holds `go list -deps`, `go.sum`, its own row, and the strike. |
| REQ-004 AC-1: doc glob lane rule | Same suite | verified | `rm-lanes-doc-globs` holds `update_when`, `docs/manifest/`, and one lane. |
| REQ-001 to REQ-004 AC-2: existing pins hold | Ran 35 pinning suites that read the standards file | verified | 36 suites passed, 0 failed. The full clean-clone suite passed with 658 feature suites and 19 regression suites. |
| The two trees match | `sync-installed.mjs --check` and the suite's `cmp` assertions | verified | Both exit 0. |
| The hooks and scripts stay unchanged | `git diff` of `hooks`, `scripts`, and `skills` against the initiative branch | verified | 0 files changed. |
| The living doc stays within its manifest | `docs-check.mjs check` | verified | `docs-check: ok (415 files)`. |

## Not verifiable

A run of Chart itself with each new rule. Chart is a coaching procedure with a human present, and no step exercises it. The rules rest on their text and the pinning suite.
