# Verification report - 0000640-codex-end-to-end-test

The agent ran the script with a fake `codex` that makes no model call. The agent made no real Codex call, because the chart holds the model calls for the human at this gate.

## What the agent started

- `bash ravintio-zero/tests/test-0000640-codex-e2e-script.sh`: 25 checks, all passed.
- `bash ravintio-zero/tests/e2e/codex-setup-e2e.sh --workdir {scratch} --codex-home {fake home}` with a fake `codex` first on `PATH`. The fake wrote a skills answer and ran no command.
- The same script with `--prepare`, which stops before any model call.
- The full suite in a clean clone of `HEAD`: 562 feature suites and 19 regression suites passed, 0 failed.

## Criteria

| Requirement | Criterion | Outcome | Evidence |
|-------------|-----------|---------|----------|
| REQ-001 | AC-1 PASS or FAIL line per check | verified | The fake run printed `PASS:` and `FAIL:` lines and a `Results:` line. |
| REQ-001 | AC-2 skill check | not-verifiable | The check read a fake answer that named `ravintio-orchestrator`. A real Codex answer is untested. The human run covers it. |
| REQ-001 | AC-3 missing tool | verified | `PATH=/usr/bin:/bin` run exits 1, prints `FAIL:` that names `codex`, and makes no workspace. |
| REQ-002 | AC-1 trusted state | not-verifiable | It needs a real trust record and a real Codex call. The human run covers it. |
| REQ-002 | AC-2 untrusted state | not-verifiable | The setup output check passed. The stub log check needs a real Codex call. The human run covers it. |
| REQ-002 | AC-3 wrong record | not-verifiable | The script prints one `FAIL:` text for a merge in the log in the trusted state. A real run is untested. |
| REQ-003 | AC-1 home unchanged | verified | The fake run printed `PASS: your Codex home is unchanged` with checksums of a fake home. |
| REQ-003 | AC-2 cleanup | verified | The workspace did not exist after the fake run. A stop signal mid-run is untested. |
| REQ-003 | AC-3 existing path | verified | The suite planted `keep.txt`, ran with that path, got exit 1, and the file remained. |
| REQ-004 | AC-1 bypass flag | verified | The suite found a planted copy that holds the flag, and found none in the script. |
| REQ-004 | AC-2 not in CI | verified | No workflow and no PowerShell runner names the script. The Bash runner lists it once as a known non-suite file. |
| REQ-004 | AC-3 mirror | verified | `cmp` found the two copies identical, and `sync-installed.mjs --check` exited 0. |

## Not verified

- A real `codex exec` call in the trusted and the untrusted state.
- A stop signal during a run.
- Whether `codex` 0.163.0 runs a shell command from `codex exec` with no approval stop (assumption A-002).
- Whether the hand-made trust record matches the hooks (assumption A-001).
