# Verification report - 0000878-stop-lines-and-the-step-lifecycle

The agent ran each new suite and the 25 impact suites. Each suite starts the real script as a child process. The script is the driver, the watcher, or the status script. Stub `claude`, `ps`, and `lsof` programs stand in where a requirement needs them. The full suite ran in a clean clone of `HEAD` with `clean-clone-test.mjs`.

| Requirement | Method | Evidence | Outcome |
|-------------|--------|----------|---------|
| REQ-001 | CLI: `test-0000878-req-001-003-stop-lines.sh` runs the stop reader on a log with a timed `Resolved:` line | The suite exits 0 and the stop clears | verified |
| REQ-002 | CLI: the driver runs a stub `claude` that prints `result` and keeps a child | The step resolves within the 200 ms grace period. The child process is gone. An unrelated process stays | verified |
| REQ-003 | CLI: the status script reads a 1 MB step log | It prints the ended-session line and reads at most 64 KB | verified |
| REQ-004 | Text check: `test-0000878-req-004-bounded-suite-wait.sh` | The validate skill names the bounded wait | verified |
| REQ-005 | CLI: the watcher runs in the background and the suite rewrites a `Complete:` line and a `Resolved:` line | Each event prints once. A new phase still prints | verified |
| REQ-006 | CLI: the watcher prints one heartbeat with stub `ps` and `lsof` | The heartbeat holds `suite running full suite`. A suite in another folder adds no part. A clean-clone suite is still named | verified |

Full suite in a clean clone of `d85039b4`: 644 feature suites passed, 0 failed. 19 regression suites passed, 0 failed.
