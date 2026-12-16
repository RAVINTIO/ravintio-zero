# Verification report - 0000902-powershell-suites-and-ci-duration

The agent ran both real runners in a fixture folder. It held one stub for each real suite name and the real weights files.

| Criterion | Method | Outcome | Observation |
|-----------|--------|---------|-------------|
| REQ-001 AC-1 | Run shards 1 to 4 of each runner | verified | Bash ran 703 suites, 703 unique. PowerShell ran 30, 30 unique |
| REQ-001 AC-2 | Named suite with a bad line and with no file | verified | The suite passes for both runners |
| REQ-001 AC-3 | Three CI attempts on PR 364 | failed in part | Runs took 436, 402, and 371 seconds. Each Windows shard took 405 seconds or less. The shards spread by 170, 127, and 65 seconds. A fourth run had one shard at 463 seconds |
| REQ-002 AC-1 and AC-2 | Stub `setup.ps1` that exits 139 or 1 | verified | The crash line appears for 139 only |
| REQ-003 AC-1 | Read the workflow job | verified | The job holds `name: eval-langfuse-client` |

The weights predict shard times of about 300 seconds for Bash and 342 to 354 seconds for Windows.
