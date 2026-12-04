# Acceptance evidence - 0000623-seven-digit-adr-collisions

## Checks

| Check | Result |
|-------|--------|
| New suite `test-0000623-req-001-seven-digit-adr.sh`, both trees | 16 passed, 0 failed |
| `test-0000485-req-001-id-collisions.sh`, both trees | 30 passed, 0 failed |
| `test-0000464-req-001-002-queue-branches.sh`, both trees | 15 passed, 0 failed |
| Repo-wide style suites `test-0000164-req-008`, `test-0000042-req-010`, `test-0000493-req-004` | pass |
| Pack tree sync (`sync-installed.mjs --check`) | clean |
| `prose-check.mjs` on the changed docs | exit 0 |
| `consistency-check.mjs` | clean |
| Baseline on the P0 commit | 530 feature suites pass, 3 fail. Regression suite 19 pass, 0 fail |
| Inherited failures | `test-0000037-req-004-remove-old-folder.sh`, `test-0000318-req-004-merge-guard-pinned.sh`, `test-0000450-req-004-report-format.sh` |
| Full suite on the final commit | Left to CI, as the chart decision allows |
| Self-correction cycles | 0 |

## Security

0 critical, 0 high, 0 medium findings. S-003 is low and accepted. See `plan/current/security-report.md`.

## Execution evidence

3 of 3 acceptance criteria and the docs claim are `verified` by running `renumberCollisions` in throwaway repos. 0 criteria are `not-verifiable`. See `plan/current/verification-report.md`.

## Docs edit pass

4 changed docs. The agent reviewed them inline instead of dispatching a subagent, because the edit adds two sentences. 0 edits, final `prose-check.mjs` exit code 0.
