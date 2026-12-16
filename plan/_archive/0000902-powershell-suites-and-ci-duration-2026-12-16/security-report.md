# Security report - 0000902-powershell-suites-and-ci-duration

## Findings

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A failed split left a Bash shard with no suite, and the run passed | `src/ravintio-zero/tests/run-tests.sh` | High | Fixed in this run. The runner exits 2, and a test covers it |
| A weights file edit can move a suite between shards | `src/ravintio-zero/tests/shard-weights.tsv` | Low | Each suite gets exactly one shard for any weights, so none drops |

## Areas checked

- Injection: the runners read a weights line as data. Both bound the name characters, the line length, and the digits.
- Credentials: the change adds no secret or token.
- Path traversal: each runner reads one fixed file beside it.
- Dependencies: the change adds none.
- Data exposure: the crash line holds an exit code and a PowerShell version.

## Risk register

A test mitigates R-001. R-002 stays accepted.

## Overall risk

Low. No critical or high finding stays open.
