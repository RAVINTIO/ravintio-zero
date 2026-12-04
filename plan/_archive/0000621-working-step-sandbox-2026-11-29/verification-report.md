# Verification report - 0000621-working-step-sandbox

The agent ran each acceptance criterion against the real scripts. The Claude Code stub stands in for the model in the suites. One live run used the real `claude` 2.1.332.

## What ran

- The 4 suites `test-0000621-req-001` to `req-004` from `ravintio-zero/tests/`. Each starts the real `initiative-run.mjs` with a stub `claude` that records its arguments.
- `node ravintio-zero/scripts/step-sandbox-probe.mjs --feature-id 0000621-working-step-sandbox --repo {worktree}` on 2026-11-29 at 10:57Z. It ran a real `claude -p` session in the sandbox and pushed to the real `origin`.
- The probe's inner script, run outside the sandbox, as a control.

## Criteria

| Requirement | Criterion | Method | Outcome | Evidence |
|-------------|-----------|--------|---------|----------|
| REQ-001 | AC-1 settings name the host | Driver run with `RAVINTIO_STEP_SANDBOX=1`, stub records `--settings` | verified | `allowedDomains` is `["github.com"]`, `enabled` is true |
| REQ-001 | AC-2 socket and write folders | Same run with `SSH_AUTH_SOCK` set | verified | One socket listed. Worktree, `.t`, control folder, and `.git` listed. An empty variable lists no socket. |
| REQ-001 | AC-3 resume keeps settings | Serial driver run that resumes | verified | Call 1 and call 2 hold the same `--settings` value |
| REQ-002 | AC-1 unset passes none | Driver run with the variable unset | verified | Stub log has no `--settings` |
| REQ-002 | AC-2 other values pass none | Driver runs with `0`, `true`, and an empty value | verified | No `--settings` in any run |
| REQ-003 | AC-1 one line per check | Probe with stub, then the live run | verified | Live output: version line, four `PASS` lines, wall clock 19 seconds, exit 0 |
| REQ-003 | AC-2 a failed check fails the probe | Probe with a stub that reports `push` as FAIL, and one that omits checks | verified | Exit 1 and `FAIL` lines |
| REQ-003 | AC-3 no socket path in output | Probe with `SSH_AUTH_SOCK` set and a stub that echoes arguments | verified | The path is absent from stdout and stderr |
| REQ-004 | AC-1 start prompt sentence | Serial driver run with the sandbox on | verified | The last argument holds the sentence |
| REQ-004 | AC-2 continue prompt sentence | Same run, second call | verified | The resume prompt holds the sentence |
| REQ-004 | AC-3 off changes nothing | Driver run with the variable unset | verified | The prompt equals `Run initiative step 1` |
| Brief | ADR-0352 holds the probe result | Read `docs/adr/0352-step-sessions-use-a-private-temp-folder.md` | verified | The 2026-11-29 revision records the four results |

## Control run

The inner probe script ran outside the sandbox. It reported `write-tmp` and `write-home` as FAIL, because both writes succeeded. Inside the sandbox the same checks reported PASS. The probe therefore tells the sandbox from no sandbox.

## Not verified

- The driver started a real step with `RAVINTIO_STEP_SANDBOX=1`. No suite or run did this. The stub suites cover the wiring, and the live probe covers the settings. The result is `not-verifiable` here because a real step run would start a full initiative step.
- The probe ran on one Claude Code version, 2.1.332, on macOS.
