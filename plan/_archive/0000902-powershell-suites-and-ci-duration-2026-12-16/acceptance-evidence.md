# Acceptance evidence - 0000902-powershell-suites-and-ci-duration

- Checks: prose, pack facts, installed copy, and docs checks pass. Self-corrections: 1, a failed split now stops the Bash run.
- Security: one High finding, fixed. One Low finding. Nothing stays open.
- Verification: each suite runs in exactly one shard for both runners.
- CI, three attempts: 436, 402, and 371 seconds. The base took 469, 508, and 472.
- Each Windows shard finished within 420 seconds, which is the chart criterion.
- Not met: the Windows shards spread by 65 to 170 seconds, above the 60-second goal. Entry 0000933 tracks it.
- Docs edit pass: 3 files fixed in 1 cycle. The prose check of the whole repo exits 0.
- Baseline: the base commit had no failing suite.
- After delivery, a repository admin adds `eval-langfuse-client` to the required checks.
