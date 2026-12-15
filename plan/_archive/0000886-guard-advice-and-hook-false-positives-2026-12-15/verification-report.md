---
title: "Verification Report - 0000886-guard-advice-and-hook-false-positives"
summary: "Execution evidence for each acceptance criterion of the feature."
---
# Verification Report - 0000886-guard-advice-and-hook-false-positives

## What ran

The agent ran the pack hook `block-forced-add.mjs` with seven Bash payloads and the helper `scratch-repo.sh` with two targets. It ran each suite named in the Test impact table through `run-tests.sh`. Nothing needed a server or a container.

## Criteria

| Requirement | Method | Outcome | Observation |
|-------------|--------|---------|-------------|
| REQ-001 | Read the rule text through `assert_rule` | verified | The rule drops the script advice and states the limit. |
| REQ-002 | Ran the helper with a new folder, then with a folder outside the scratch root | verified | The first run exited 0 and made one commit with two files. The second exited 2. |
| REQ-003 | Read the dispatch rule and both skeleton prompts | verified | Both prompts name the helper. |
| REQ-004 | Read the start action rule. Ran `gate-write` with a redirect into `.t/baseline.out` and no design. | verified | The rule names `mktemp -d` and `$TMPDIR`. The hook exited 2. |
| REQ-005 | Ran the hook on `gh pr` and `gh issue` calls with a quoted `git add` title | verified | Exit 0 for each. |
| REQ-006 | Ran a quoted `$(` substitution, a backtick, and a forced add after the call | verified | Exit 2 for each. |
| REQ-007 | Ran `sh -c`, `eval`, and `gh api` forms | verified | Exit 2 for each. |
| REQ-008 | Ran a subshell, a brace group, and a `case` pattern after a `gh` call | verified | Exit 2 for each. |
| REQ-009 | Ran a redirect and a brace expansion after a `gh` call | verified | Exit 2 for each. |
| REQ-010 | Ran an ANSI-C title with an escaped closing quote that hides a substitution | verified | Exit 2. Before the fix the same call exited 0. |

## Self-correction

One cycle. The security review found the REQ-010 bypass. The fix is in `block-forced-add.mjs`, with a test in `test-0000886-req-005-009-quoted-gh-text.sh`.
