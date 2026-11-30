#!/usr/bin/env bash
# Tests for feature 0000643 REQ-001: the Langfuse reporter sends one tagged trace per brief.
# AC-1: one tagged trace per brief. AC-2: one score per present rubric item. AC-3: an empty run.
# Also covers missingKeys, redact, baseUrlProblem, and loadClient with a fake module path.
# S-007: loadClient resolves the langfuse package from its own folder only.
# S-012: baseUrlProblem refuses an unset URL and a remote http:// URL.

set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/helpers/assert.sh"

REPORTER="${EVAL_LANGFUSE:-$SCRIPT_DIR/../scripts/eval-langfuse/index.mjs}"

TMP_ROOT="$(mktemp -d)"
trap 'rm -rf "$TMP_ROOT"' EXIT

# A fake langfuse module. The Langfuse class keeps its options, and each client call goes to a list.
FAKE="$TMP_ROOT/fake-langfuse.mjs"
cat > "$FAKE" <<'FAKE'
export class Langfuse {
  constructor(options) {
    this.options = options;
    this.calls = [];
    this.count = 0;
  }
  async createDataset(arg) { this.calls.push(['createDataset', arg]); }
  trace(arg) { this.count += 1; const id = 'trace-' + this.count; this.calls.push(['trace', arg]); return { id }; }
  score(arg) { this.calls.push(['score', arg]); }
  async createDatasetItem(arg) { this.calls.push(['createDatasetItem', arg]); }
  async createDatasetRunItem(arg) { this.calls.push(['createDatasetRunItem', arg]); }
  async flushAsync() { this.calls.push(['flushAsync']); }
}
FAKE

# The driver prints one name=value line per fact. Each assertion reads one line.
DRIVER="$TMP_ROOT/driver.mjs"
cat > "$DRIVER" <<'DRIVER'
import { pathToFileURL } from 'node:url';

const [reporterPath, fakePath] = process.argv.slice(2);
const { missingKeys, redact, baseUrlProblem, loadClient, reportRun } = await import(pathToFileURL(reporterPath).href);
const out = (name, value) => console.log(`${name}=${JSON.stringify(value)}`);

out('missing_all', missingKeys({}));
out('missing_empty', missingKeys({ LANGFUSE_PUBLIC_KEY: '', LANGFUSE_SECRET_KEY: 'sk-x' }));
out('missing_none', missingKeys({ LANGFUSE_PUBLIC_KEY: 'pk-x', LANGFUSE_SECRET_KEY: 'sk-x' }));

const env = { LANGFUSE_PUBLIC_KEY: 'pk-abc', LANGFUSE_SECRET_KEY: 'sk-xyz', LANGFUSE_BASEURL: 'http://localhost:3000' };
out('redact', redact('bad pk-abc and sk-xyz and pk-abc', env));
out('redact_empty', redact('plain text', { LANGFUSE_PUBLIC_KEY: '', LANGFUSE_SECRET_KEY: 'sk-xyz' }));

// baseUrlProblem returns a message that names the variable, or null when the URL is safe.
const problem = (value) => {
  const text = baseUrlProblem(value === undefined ? {} : { LANGFUSE_BASEURL: value });
  return text === null ? null : { names: text.includes('LANGFUSE_BASEURL'), cloud: text.includes('Langfuse Cloud'), http: text.includes('http://') };
};
out('base_unset', problem(undefined));
out('base_empty', problem(''));
out('base_remote_http', problem('http://langfuse.example.test:3000'));
out('base_remote_http_upper', problem('HTTP://langfuse.example.test'));
out('base_userinfo_trick', problem('http://localhost@evil.example.test:3000'));
out('base_prefix_trick', problem('http://localhost.evil.example.test'));
out('base_localhost', problem('http://localhost:37300'));
out('base_ipv4', problem('http://127.0.0.1:3000'));
out('base_ipv6', problem('http://[::1]:3000'));
out('base_https_remote', problem('https://langfuse.example.test'));

const client = await loadClient(env, fakePath);
out('options', client.options);
const noBase = await loadClient({ LANGFUSE_PUBLIC_KEY: 'pk-abc', LANGFUSE_SECRET_KEY: 'sk-xyz' }, fakePath);
out('options_no_base', 'baseUrl' in noBase.options);

let message = '';
try {
  await loadClient(env, fakePath + '.absent');
} catch (error) {
  message = error.message;
}
out('load_error', message);

const rows = [
  { name: '01-brief', score: 100, note: 'ok', criteria: { met: 3, total: 4 }, toolCalls: 12, tokens: 900, costUsd: 0.5 },
  { name: '02-brief', score: 80, note: 'two Blocked', criteria: null, toolCalls: null, tokens: null, costUsd: null },
  { name: '03-brief', score: 0, note: 'failed', criteria: { met: 0, total: 0 }, toolCalls: 3, tokens: 10, costUsd: null },
];
const run = { skill: 'ravintio-plan', skillCommit: 'abcdef1234567890', model: 'opus', rows };
const full = await loadClient(env, fakePath);
out('count', await reportRun(full, run));
out('calls', full.calls);

const empty = await loadClient(env, fakePath);
out('empty_count', await reportRun(empty, { ...run, rows: [] }));
out('empty_calls', empty.calls);
DRIVER

OUT="$(node "$DRIVER" "$REPORTER" "$FAKE" 2> "$TMP_ROOT/stderr")"
CODE=$?
field() { printf '%s\n' "$OUT" | sed -n "s/^$1=//p"; }
# Evaluate a JavaScript expression over the parsed calls list. The expression sees c.
query() {
  field "$1" | node -e "let d='';process.stdin.on('data',x=>d+=x);process.stdin.on('end',()=>{const c=JSON.parse(d);console.log($2);});" 2>/dev/null
}

assert_equals "0" "$CODE" "driver: imports the reporter and runs to the end"

# missingKeys
assert_equals '["LANGFUSE_PUBLIC_KEY","LANGFUSE_SECRET_KEY"]' "$(field missing_all)" "missingKeys: names both absent keys"
assert_equals '["LANGFUSE_PUBLIC_KEY"]' "$(field missing_empty)" "missingKeys: an empty value counts as absent"
assert_equals '[]' "$(field missing_none)" "missingKeys: base URL is optional"

# redact
assert_equals '"bad [redacted] and [redacted] and [redacted]"' "$(field redact)" "redact: replaces every key value"
assert_equals '"plain text"' "$(field redact_empty)" "redact: ignores an empty key"

# baseUrlProblem (S-012)
assert_equals '{"names":true,"cloud":true,"http":false}' "$(field base_unset)" "baseUrlProblem: an unset URL names the variable and Langfuse Cloud"
assert_equals '{"names":true,"cloud":true,"http":false}' "$(field base_empty)" "baseUrlProblem: an empty URL counts as unset"
assert_equals '{"names":true,"cloud":false,"http":true}' "$(field base_remote_http)" "baseUrlProblem: a remote http:// URL is a problem"
assert_equals '{"names":true,"cloud":false,"http":true}' "$(field base_remote_http_upper)" "baseUrlProblem: the scheme check ignores case"
assert_equals '{"names":true,"cloud":false,"http":true}' "$(field base_userinfo_trick)" "baseUrlProblem: a user name of localhost does not make the host local"
assert_equals '{"names":true,"cloud":false,"http":true}' "$(field base_prefix_trick)" "baseUrlProblem: a host that starts with localhost is not local"
assert_equals 'null' "$(field base_localhost)" "baseUrlProblem: http://localhost is allowed"
assert_equals 'null' "$(field base_ipv4)" "baseUrlProblem: http://127.0.0.1 is allowed"
assert_equals 'null' "$(field base_ipv6)" "baseUrlProblem: http://[::1] is allowed"
assert_equals 'null' "$(field base_https_remote)" "baseUrlProblem: a remote https:// URL is allowed"

# loadClient
assert_equals '{"publicKey":"pk-abc","secretKey":"sk-xyz","baseUrl":"http://localhost:3000"}' "$(field options)" "loadClient: builds the client from the variables"
assert_equals 'false' "$(field options_no_base)" "loadClient: omits baseUrl when absent"
LOAD_ERROR="$(field load_error)"
assert_contains "npm ci" "$LOAD_ERROR" "loadClient: a failed import says to run npm ci"
assert_contains "ravintio-zero/scripts/eval-langfuse" "$LOAD_ERROR" "loadClient: the message names the folder"
assert_not_contains "pk-abc" "$LOAD_ERROR" "loadClient: the message holds no public key"
assert_not_contains "sk-xyz" "$LOAD_ERROR" "loadClient: the message holds no secret key"

# S-007: a copy of the module in a folder with no node_modules must not load a langfuse package from a parent folder.
DECOY_ROOT="$TMP_ROOT/decoy"
mkdir -p "$DECOY_ROOT/node_modules/langfuse" "$DECOY_ROOT/a/b" "$DECOY_ROOT/own/node_modules/langfuse"
for dir in "$DECOY_ROOT/node_modules/langfuse" "$DECOY_ROOT/own/node_modules/langfuse"; do
  printf '{"name":"langfuse","version":"0.0.0","type":"module","main":"index.js"}\n' > "$dir/package.json"
  printf 'export class Langfuse { constructor(options) { this.options = options; this.from = %s; } }\n' "\"${dir##*/decoy/}\"" > "$dir/index.js"
done
cp "$REPORTER" "$DECOY_ROOT/a/b/index.mjs"
cp "$REPORTER" "$DECOY_ROOT/own/index.mjs"
RESOLVE_DRIVER="$TMP_ROOT/resolve-driver.mjs"
cat > "$RESOLVE_DRIVER" <<'RESOLVE'
import { pathToFileURL } from 'node:url';

const { loadClient } = await import(pathToFileURL(process.argv[2]).href);
const env = { LANGFUSE_PUBLIC_KEY: 'pk-abc', LANGFUSE_SECRET_KEY: 'sk-xyz' };
try {
  const client = await loadClient(env);
  console.log('loaded=' + client.from);
} catch (error) {
  console.log('error=' + error.message);
}
RESOLVE
DECOY_OUT="$(node "$RESOLVE_DRIVER" "$DECOY_ROOT/a/b/index.mjs" 2>&1)"
assert_contains "error=" "$DECOY_OUT" "S-007: a decoy package in a parent folder does not load"
assert_contains "npm ci" "$DECOY_OUT" "S-007: the refusal says to run npm ci"
assert_not_contains "loaded=" "$DECOY_OUT" "S-007: the decoy never builds a client"
assert_not_contains "pk-abc" "$DECOY_OUT" "S-007: the refusal holds no key value"
OWN_OUT="$(node "$RESOLVE_DRIVER" "$DECOY_ROOT/own/index.mjs" 2>&1)"
assert_equals "loaded=own/node_modules/langfuse" "$OWN_OUT" "S-007: a package in the module's own node_modules loads"

# AC-1: one tagged trace per brief.
assert_equals "3" "$(field count)" "AC-1: reportRun returns the trace count"
assert_equals "3" "$(query calls "c.filter(x=>x[0]==='trace').length")" "AC-1: the client gets three traces"
assert_equals "3" "$(query calls "c.filter(x=>x[0]==='createDatasetRunItem').length")" "AC-1: the client gets three dataset run items"
assert_equals '["skill:ravintio-plan","commit:abcdef1234567890","model:opus"]' "$(query calls "JSON.stringify(c.find(x=>x[0]==='trace')[1].tags)")" "AC-1: each trace holds the skill, commit, and model tags"
assert_equals "3" "$(query calls "c.filter(x=>x[0]==='trace'&&x[1].tags.join()==='skill:ravintio-plan,commit:abcdef1234567890,model:opus').length")" "AC-1: all three traces hold the tags"
assert_equals '{"skill":"ravintio-plan","skillCommit":"abcdef1234567890","model":"opus","note":"ok"}' "$(query calls "JSON.stringify(c.find(x=>x[0]==='trace')[1].metadata)")" "AC-1: the trace metadata holds the note"
assert_equals "01-brief" "$(query calls "c.find(x=>x[0]==='trace')[1].name")" "AC-1: the trace takes the brief name"
assert_equals '{"runName":"ravintio-plan@abcdef1-opus","datasetItemId":"01-brief","traceId":"trace-1"}' "$(query calls "JSON.stringify(c.find(x=>x[0]==='createDatasetRunItem')[1])")" "AC-1: the run name holds the skill, seven characters of commit, and model"
assert_equals '{"datasetName":"ravintio-skill-evaluation","id":"01-brief","input":{"brief":"01-brief"}}' "$(query calls "JSON.stringify(c.find(x=>x[0]==='createDatasetItem')[1])")" "AC-1: one dataset item per brief"
assert_equals '1' "$(query calls "c.filter(x=>x[0]==='createDataset').length")" "AC-1: the dataset is created once"
assert_equals '{"name":"ravintio-skill-evaluation"}' "$(query calls "JSON.stringify(c.find(x=>x[0]==='createDataset')[1])")" "AC-1: the dataset takes the fixed name"
assert_equals 'flushAsync' "$(query calls "c[c.length-1][0]")" "AC-1: the last call flushes the client"
assert_equals '1' "$(query calls "c.filter(x=>x[0]==='flushAsync').length")" "AC-1: the client flushes once"

# AC-2: one score per present rubric item.
assert_equals '["workflow","criteria","tool_calls","tokens","cost_usd"]' "$(query calls "JSON.stringify(c.filter(x=>x[0]==='score'&&x[1].traceId==='trace-1').map(x=>x[1].name))")" "AC-2: a full row gets all five scores"
assert_equals '["workflow"]' "$(query calls "JSON.stringify(c.filter(x=>x[0]==='score'&&x[1].traceId==='trace-2').map(x=>x[1].name))")" "AC-2: a row with null items gets only the workflow score"
assert_equals '0' "$(query calls "c.filter(x=>x[0]==='score'&&x[1].traceId==='trace-2'&&x[1].name==='cost_usd').length")" "AC-2: a null cost gets no cost_usd score"
assert_equals '75' "$(query calls "c.find(x=>x[0]==='score'&&x[1].traceId==='trace-1'&&x[1].name==='criteria')[1].value")" "AC-2: criteria is met over total as a percentage"
assert_equals '["workflow","tool_calls","tokens"]' "$(query calls "JSON.stringify(c.filter(x=>x[0]==='score'&&x[1].traceId==='trace-3').map(x=>x[1].name))")" "AC-2: a criteria total of 0 gets no criteria score"
assert_equals '0.5' "$(query calls "c.find(x=>x[0]==='score'&&x[1].name==='cost_usd')[1].value")" "AC-2: the cost score holds the cost"

# AC-3: an empty run.
assert_equals "0" "$(field empty_count)" "AC-3: an empty run returns 0"
assert_equals '[]' "$(field empty_calls)" "AC-3: an empty run calls nothing on the client"

print_summary
