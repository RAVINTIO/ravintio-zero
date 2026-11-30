#!/usr/bin/env bash
# Tests for feature 0000643 REQ-002: eval-run.mjs takes skill, model, ref, and Langfuse options and writes results.json.
# AC-1: options reach the clone, the command, and the results file. AC-2: usage and criteria reach the results file.
# AC-3: a missing key stops the run before any model call.
# Also covers a failed ref, a failing report, no key in any output, and a default run that never loads the module.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

SCRIPT="${EVAL_RUN:-$SCRIPT_DIR/../scripts/eval-run.mjs}"

TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "$TMP_ROOT"' EXIT

export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.test
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.test
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
unset CI GITHUB_ACTIONS LANGFUSE_PUBLIC_KEY LANGFUSE_SECRET_KEY LANGFUSE_BASEURL

# A repo with three commits. C1 adds the skill file for skill s. C2 carries the tag r. C3 is HEAD.
REPO="$TMP_ROOT/repo"
git init -q -b main "$REPO"
mkdir -p "$REPO/ravintio-zero/skills/s"
echo one > "$REPO/ravintio-zero/skills/s/SKILL.md"
echo seed > "$REPO/seed.txt"
git -C "$REPO" add ravintio-zero/skills/s/SKILL.md seed.txt
git -C "$REPO" commit -q -m c1
C1="$(git -C "$REPO" rev-parse HEAD)"
echo two > "$REPO/seed.txt"
git -C "$REPO" add seed.txt
git -C "$REPO" commit -q -m c2
git -C "$REPO" tag r
C2="$(git -C "$REPO" rev-parse HEAD)"
echo three > "$REPO/seed.txt"
git -C "$REPO" add seed.txt
git -C "$REPO" commit -q -m c3
C3="$(git -C "$REPO" rev-parse HEAD)"

BRIEFS="$TMP_ROOT/briefs"
mkdir -p "$BRIEFS"
for n in 1 2; do
  printf '# Brief %s\n\nMARKER-%s\n' "$n" "$n" > "$BRIEFS/0$n-brief.md"
done

# Stub claude. It logs its arguments as a JSON array and the commit it runs in, then prints result JSON.
# STUB_PLAIN makes it print text that is not JSON. STUB_NOREPORT skips the verification report.
STUB="$TMP_ROOT/claude-stub"
cat > "$STUB" <<'STUB'
#!/usr/bin/env bash
echo "call" >> "$STUB_LOG"
node -e 'console.log(JSON.stringify(process.argv.slice(1)))' -- "$@" >> "$STUB_ARGS"
git rev-parse HEAD >> "$STUB_HEADS"
dir="plan/_archive/run-$$"
mkdir -p "$dir"
printf '# Build Log\n\n### P0: Discovery\n\n' > "$dir/build-log.md"
if [ -z "${STUB_NOREPORT:-}" ]; then
  cat > "$dir/verification-report.md" <<'REPORT'
# Verification report

| Item | Note |
|------|------|
| a | b |

| Criterion | Outcome |
|-----------|---------|
| AC-1 | verified |
| AC-2 | verified |
| AC-3 | failed |
| AC-4 |  verified  |
REPORT
fi
if [ -n "${STUB_PLAIN:-}" ]; then
  echo "plain text, not json"
else
  echo '{"type":"result","total_cost_usd":0.42,"num_turns":7,"usage":{"input_tokens":100,"output_tokens":50,"cache_creation_input_tokens":20,"cache_read_input_tokens":30}}'
fi
exit 0
STUB
chmod +x "$STUB"

# A fake Langfuse module. It records each call in the file named by FAKE_LOG and writes FAKE_LOADED on import.
FAKE="$TMP_ROOT/fake-langfuse.mjs"
cat > "$FAKE" <<'FAKE'
import { appendFileSync, writeFileSync } from 'node:fs';

if (process.env.FAKE_LOADED) writeFileSync(process.env.FAKE_LOADED, 'loaded');
const log = (name, arg) => appendFileSync(process.env.FAKE_LOG, JSON.stringify([name, arg]) + '\n');

export class Langfuse {
  constructor(options) { this.options = options; this.count = 0; log('constructor', Object.keys(options)); }
  async createDataset(arg) {
    log('createDataset', arg);
    if (process.env.FAKE_FAIL) {
      throw new Error('upload failed for ' + this.options.publicKey + ' and ' + this.options.secretKey);
    }
  }
  trace(arg) { this.count += 1; log('trace', arg); return { id: 'trace-' + this.count }; }
  score(arg) { log('score', arg); }
  async createDatasetItem(arg) { log('createDatasetItem', arg); }
  async createDatasetRunItem(arg) { log('createDatasetRunItem', arg); }
  async flushAsync() { log('flushAsync', null); }
}
FAKE

PK="pk-lf-""0123abcd-4567"
SK="sk-lf-""89ef0123-abcd"

reset_logs() {
  : > "$TMP_ROOT/log"
  : > "$TMP_ROOT/args"
  : > "$TMP_ROOT/heads"
  : > "$TMP_ROOT/fakelog"
  rm -f "$TMP_ROOT/loaded"
}

run() {
  reset_logs
  STUB_LOG="$TMP_ROOT/log" STUB_ARGS="$TMP_ROOT/args" STUB_HEADS="$TMP_ROOT/heads" \
    FAKE_LOG="$TMP_ROOT/fakelog" FAKE_LOADED="$TMP_ROOT/loaded" \
    node "$SCRIPT" --repo "$REPO" --briefs "$BRIEFS" --out "$TMP_ROOT/out-$1" --claude "$STUB" "${@:2}" > "$TMP_ROOT/stdout" 2> "$TMP_ROOT/stderr"
  echo $? > "$TMP_ROOT/code"
}
calls() { wc -l < "$TMP_ROOT/log" | tr -d ' '; }
# Evaluate a JavaScript expression over the parsed results.json of one run. The expression sees r.
results() {
  node -e "const r=JSON.parse(require('fs').readFileSync('$TMP_ROOT/out-$1/results.json','utf8'));console.log($2);" 2>/dev/null
}
# Evaluate a JavaScript expression over the stub argument arrays of the first call. The expression sees a.
stub_args() {
  head -n 1 "$TMP_ROOT/args" | node -e "let d='';process.stdin.on('data',x=>d+=x);process.stdin.on('end',()=>{const a=JSON.parse(d);console.log($1);});" 2>/dev/null
}
# Evaluate a JavaScript expression over the fake client calls. The expression sees c.
fake_calls() {
  node -e "const c=require('fs').readFileSync('$TMP_ROOT/fakelog','utf8').split('\n').filter(Boolean).map(l=>JSON.parse(l));console.log($1);" 2>/dev/null
}

# AC-1: options reach the clone, the command, and the results file.
run a --yes --skill s --model m --ref r --claude-args "--extra"
assert_equals "0" "$(cat "$TMP_ROOT/code")" "AC-1: exit 0"
assert_equals "true" "$(stub_args "a.includes('--model')&&a[a.indexOf('--model')+1]==='m'")" "AC-1: the stub gets --model m"
assert_equals "true" "$(stub_args "a[a.indexOf('--output-format')+1]==='json'")" "AC-1: the stub gets --output-format json"
assert_equals "true" "$(stub_args "a[0]==='-p'&&a.indexOf('--output-format')===2&&a.indexOf('--extra')>a.indexOf('--output-format')")" "AC-1: the format flag follows the prompt and precedes the user arguments"
assert_equals "$C2" "$(head -n 1 "$TMP_ROOT/heads")" "AC-1: the clone runs at the commit of r"
assert_equals "s" "$(results a "r.skill")" "AC-1: results.json holds the skill"
assert_equals "m" "$(results a "r.model")" "AC-1: results.json holds the model"
assert_equals "r" "$(results a "r.ref")" "AC-1: results.json holds the ref"
assert_equals "$C1" "$(results a "r.skillCommit")" "AC-1: the skill commit is the last commit that touched the skill folder"
assert_equals "2" "$(results a "r.briefs.length")" "AC-1: results.json holds one object per brief"
assert_equals "01-brief" "$(results a "r.briefs[0].name")" "AC-1: the brief object holds the name"
assert_equals "100" "$(results a "r.briefs[0].score")" "AC-1: the brief object holds the score"
assert_equals "ok" "$(results a "r.briefs[0].note")" "AC-1: the brief object holds the note"
assert_contains "| 01-brief | 100 |" "$(cat "$TMP_ROOT/stdout")" "AC-1: the table still prints"

# Defaults: skill, model label, ref, and no --model argument.
run b --yes
assert_equals "ravintio-orchestrator" "$(results b "r.skill")" "defaults: the skill is ravintio-orchestrator"
assert_equals "default" "$(results b "r.model")" "defaults: the model label is default"
assert_equals "HEAD" "$(results b "r.ref")" "defaults: the ref is HEAD"
assert_equals "false" "$(stub_args "a.includes('--model')")" "defaults: no --model argument without --model"
assert_equals "true" "$(stub_args "a.includes('--output-format')")" "defaults: --output-format json still goes in"
assert_equals "$C3" "$(head -n 1 "$TMP_ROOT/heads")" "defaults: the clone runs at HEAD"
assert_equals "$C3" "$(results b "r.skillCommit")" "defaults: a skill with no commit falls back to HEAD of the clone"

# A ref that does not exist scores every brief 0.
run c --yes --ref no-such-ref
assert_equals "0" "$(cat "$TMP_ROOT/code")" "ref: a missing ref still exits 0"
assert_equals "0" "$(calls)" "ref: a missing ref makes no claude call"
assert_contains "| 01-brief | 0 | ref not found |" "$(cat "$TMP_ROOT/stdout")" "ref: the note reads ref not found"
assert_equals "null" "$(results c "r.briefs[0].costUsd")" "ref: a failed brief holds null cost"
assert_equals "null" "$(results c "r.briefs[0].criteria")" "ref: a failed brief holds null criteria"

# AC-2: usage and criteria reach the results file.
run d --yes
assert_equals "0.42" "$(results d "r.briefs[0].costUsd")" "AC-2: costUsd comes from total_cost_usd"
assert_equals "7" "$(results d "r.briefs[0].toolCalls")" "AC-2: toolCalls comes from num_turns"
assert_equals "200" "$(results d "r.briefs[0].tokens")" "AC-2: tokens sums the four usage counts"
assert_equals '{"met":3,"total":4}' "$(results d "JSON.stringify(r.briefs[0].criteria)")" "AC-2: criteria counts verified rows over the Outcome table rows"
STUB_PLAIN=1 run e --yes
assert_equals "null" "$(results e "r.briefs[0].costUsd")" "AC-2: output that is not JSON gives null cost"
assert_equals "null" "$(results e "r.briefs[0].toolCalls")" "AC-2: output that is not JSON gives null tool calls"
assert_equals "null" "$(results e "r.briefs[0].tokens")" "AC-2: output that is not JSON gives null tokens"
assert_equals '{"met":3,"total":4}' "$(results e "JSON.stringify(r.briefs[0].criteria)")" "AC-2: criteria do not depend on the JSON output"
STUB_NOREPORT=1 run f --yes
assert_equals "null" "$(results f "r.briefs[0].criteria")" "AC-2: no verification report gives null criteria"
assert_equals "100" "$(results f "r.briefs[0].score")" "AC-2: no verification report leaves the score alone"

# AC-3: a missing key stops the run before any model call.
LANGFUSE_PUBLIC_KEY="$PK" run g --yes --langfuse --langfuse-module "$FAKE"
assert_equals "2" "$(cat "$TMP_ROOT/code")" "AC-3: a missing secret key exits 2"
assert_equals "0" "$(calls)" "AC-3: the stub makes no call"
assert_contains "LANGFUSE_SECRET_KEY" "$(cat "$TMP_ROOT/stderr")" "AC-3: the message names LANGFUSE_SECRET_KEY"
assert_not_contains "$PK" "$(cat "$TMP_ROOT/stderr")" "AC-3: the message holds no key value"
assert_equals "no" "$([ -e "$TMP_ROOT/out-g/results.json" ] && echo yes || echo no)" "AC-3: no results.json is written"
run h --yes --langfuse --langfuse-module "$FAKE"
assert_equals "2" "$(cat "$TMP_ROOT/code")" "AC-3: no keys exits 2"
assert_contains "LANGFUSE_PUBLIC_KEY" "$(cat "$TMP_ROOT/stderr")" "AC-3: the message also names LANGFUSE_PUBLIC_KEY"
LANGFUSE_PUBLIC_KEY="$PK" LANGFUSE_SECRET_KEY="$SK" run i --yes --langfuse --langfuse-module "$TMP_ROOT/absent.mjs"
assert_equals "2" "$(cat "$TMP_ROOT/code")" "AC-3: a module that does not load exits 2"
assert_equals "0" "$(calls)" "AC-3: a module that does not load makes no claude call"
assert_contains "npm ci" "$(cat "$TMP_ROOT/stderr")" "AC-3: the message gives the install step"
assert_not_contains "$SK" "$(cat "$TMP_ROOT/stderr")" "AC-3: the load message holds no key value"
LANGFUSE_PUBLIC_KEY="$PK" LANGFUSE_SECRET_KEY="$SK" CI=true run j --yes --langfuse --langfuse-module "$FAKE"
assert_equals "2" "$(cat "$TMP_ROOT/code")" "AC-3: CI still refuses first"
assert_equals "no" "$([ -s "$TMP_ROOT/fakelog" ] && echo yes || echo no)" "AC-3: CI refusal loads no client"

# A run with --langfuse reports one trace per brief and leaks no key.
LANGFUSE_PUBLIC_KEY="$PK" LANGFUSE_SECRET_KEY="$SK" run k --yes --langfuse --langfuse-module "$FAKE" --skill s --model m
assert_equals "0" "$(cat "$TMP_ROOT/code")" "report: exit 0"
assert_equals "2" "$(fake_calls "c.filter(x=>x[0]==='trace').length")" "report: one trace per brief"
assert_equals '["publicKey","secretKey"]' "$(fake_calls "JSON.stringify(c.find(x=>x[0]==='constructor')[1])")" "report: the client takes the keys from the environment"
assert_equals "true" "$(fake_calls "c.find(x=>x[0]==='trace')[1].tags.includes('skill:s')&&c.find(x=>x[0]==='trace')[1].tags.includes('commit:$C1')&&c.find(x=>x[0]==='trace')[1].tags.includes('model:m')")" "report: the trace holds the skill, commit, and model tags"
assert_equals "true" "$(fake_calls "c.some(x=>x[0]==='score'&&x[1].name==='cost_usd'&&x[1].value===0.42)")" "report: the cost reaches a score"
assert_equals "flushAsync" "$(fake_calls "c[c.length-1][0]")" "report: the last call flushes the client"
assert_equals "results.json" "$(ls "$TMP_ROOT/out-k" | grep '^results.json$')" "report: results.json exists before the report"
LEAK="$(cat "$TMP_ROOT/stdout" "$TMP_ROOT/stderr" "$TMP_ROOT/out-k/results.json" "$TMP_ROOT/out-k/results.md" "$TMP_ROOT/out-k/01-brief/claude-output.txt")"
assert_not_contains "$PK" "$LEAK" "no key: the public key appears in no output"
assert_not_contains "$SK" "$LEAK" "no key: the secret key appears in no output"

# A failing client prints one redacted line and keeps exit 0.
FAKE_FAIL=1 LANGFUSE_PUBLIC_KEY="$PK" LANGFUSE_SECRET_KEY="$SK" run l --yes --langfuse --langfuse-module "$FAKE"
assert_equals "0" "$(cat "$TMP_ROOT/code")" "failing report: the exit code stays 0"
assert_equals "1" "$(wc -l < "$TMP_ROOT/stderr" | tr -d ' ')" "failing report: one stderr line"
assert_equals "eval-run: Langfuse report failed: upload failed for [redacted] and [redacted]" "$(cat "$TMP_ROOT/stderr")" "failing report: the line holds [redacted] for each key"
LEAK="$(cat "$TMP_ROOT/stdout" "$TMP_ROOT/stderr" "$TMP_ROOT/out-l/results.json")"
assert_not_contains "$PK" "$LEAK" "failing report: no public key in any output"
assert_not_contains "$SK" "$LEAK" "failing report: no secret key in any output"
assert_contains "| 01-brief | 100 |" "$(cat "$TMP_ROOT/stdout")" "failing report: the table still prints"

# The default run never loads the module.
run m --yes --langfuse-module "$FAKE"
assert_equals "0" "$(cat "$TMP_ROOT/code")" "default: exit 0 without --langfuse"
assert_equals "no" "$([ -e "$TMP_ROOT/loaded" ] && echo yes || echo no)" "default: the module never loads without --langfuse"
assert_equals "no" "$([ -s "$TMP_ROOT/fakelog" ] && echo yes || echo no)" "default: the client gets no call without --langfuse"

print_summary
