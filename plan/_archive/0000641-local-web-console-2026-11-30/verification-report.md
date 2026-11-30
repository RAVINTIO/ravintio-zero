# Verification report - 0000641-local-web-console

Method: the agent started `console.mjs` on a fixture repo and used `curl`. Nothing ran against production. The agent stopped the console after each run.

| Criterion | Method | Outcome | Evidence |
|-----------|--------|---------|----------|
| REQ-001 AC-1 status matches the script | `curl /api/status`, `initiative-status.mjs` | verified | Both report 1 done, 1 running, 0 pending of 2 steps |
| REQ-001 AC-2 no initiative | suite `test-0000641-req-001-002-readers.sh` | verified | `initiative` is null |
| REQ-001 AC-3 symlinked path | same suite | verified | `error` names the refusal |
| REQ-002 AC-1 step detail and events | `curl /api/step/2` | verified | phase P2, 1 unit done |
| REQ-002 AC-2 log redaction | same suite | verified | the token shows as `[redacted]` |
| REQ-002 AC-3 empty queue and poll rate | same suite, fake `gh` | verified | `items` is `[]`, one `gh` call |
| REQ-003 AC-1 no token | `curl` with no token | verified | 403 |
| REQ-003 AC-2 foreign Origin | `curl -X POST` with a foreign `Origin` | verified | 403, no file written |
| REQ-003 AC-3 loopback only | `lsof` on the listener | verified | `127.0.0.1:{port}`, `--host` exits 1 |
| REQ-004 AC-1 pause and cancel | `curl -X POST /api/pause`, then cancel | verified | the pause file appeared, then went |
| REQ-004 AC-2 start refuses a lock | suite `test-0000641-req-004-005-controls.sh` | verified | 409, no process starts |
| REQ-004 AC-3 stop signals the lock pid only | same suite, two `sleep` processes | verified | only the lock pid ended |
| REQ-005 AC-1 queue item | same suite | verified | `initiative-queue.mjs list` prints it |
| REQ-005 AC-2 drain | same suite | verified | `drained: {name}`, then `drained: none` |
| REQ-005 AC-3 no forbidden route | `curl -X POST` to a PR-join route | verified | 404 |
| REQ-006 AC-1 read-only | suite `test-0000641-req-003-006-server.sh` | verified | pause answers 403 |
| REQ-006 AC-2 gated run view | same suite | verified | phase P2, and null with no run |
| REQ-006 AC-3 health | same suite | verified | two worktrees with sizes |
| REQ-007 docs | suite `test-0000641-req-007-docs.sh` | verified | 12 checks pass |
| Page renders and updates | browser | not-verifiable | The Playwright browser failed to start (`Socket directory path is too long`). The page script parses with `new Function`, every element id it reads exists, and the page holds no `innerHTML`. |

The agent also ran the console on this repo. `/api/status`, `/api/step/28`, `/api/queue`, and `/api/events` answered with real data.
