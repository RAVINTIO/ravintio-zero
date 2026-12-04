// Sends the results of one evaluation run to Langfuse v4 (0000643 ADR-0375).
//
// The folder holds the only npm dependencies in the pack. The default runner never loads this file.
// The runner loads it when the maintainer passes --langfuse. sdk.mjs is the only module that imports
// packages. loadClient imports it after it finds each pinned package in this folder's node_modules,
// so a package in a parent folder never loads.
//
// Exports:
//   missingKeys(env)               names of the required key variables that env lacks
//   baseUrlProblem(env)            a message when LANGFUSE_BASE_URL is unset or sends keys over remote http, else null
//   redact(text, env)              text with each key value replaced by [redacted]
//   oneLine(text, env)             redacted text on one line, cut to a fixed length
//   loadClient(env, modulePath)    a Langfuse client, built from env
//   reportRun(client, run)         one trace per brief row, its scores, and the count of traces

import { existsSync, readFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';

const REQUIRED_KEYS = ['LANGFUSE_PUBLIC_KEY', 'LANGFUSE_SECRET_KEY'];
const DATASET_NAME = 'ravintio-skill-evaluation';
const HERE = dirname(fileURLToPath(import.meta.url));
const LOOPBACK_HOSTS = ['localhost', '127.0.0.1', '[::1]'];
const INSTALL_HINT = 'Run npm ci in ravintio-zero/scripts/eval-langfuse, then try again.';
const MESSAGE_LIMIT = 600;

export function missingKeys(env) {
  return REQUIRED_KEYS.filter((name) => !env[name]);
}

// The Basic authorisation value holds both keys in base64, so it counts as a key value.
export function redact(text, env) {
  const secrets = REQUIRED_KEYS.map((name) => env[name]).filter(Boolean);
  if (secrets.length === REQUIRED_KEYS.length) secrets.unshift(Buffer.from(secrets.join(':')).toString('base64'));
  return secrets.reduce((result, secret) => result.split(secret).join('[redacted]'), String(text));
}

// A server message is untrusted text. Redaction runs before the cut, so a cut never splits a key.
export function oneLine(text, env) {
  const line = redact(text, env).replace(/[\u0000-\u001f\u007f-\u009f]+/g, ' ').trim();
  return line.length > MESSAGE_LIMIT ? `${line.slice(0, MESSAGE_LIMIT)}...` : line;
}

// Returns a message when the base URL would send the keys to Langfuse Cloud or over remote http. Else null.
// The message never holds the URL value, because a URL can carry a credential.
export function baseUrlProblem(env) {
  const value = env.LANGFUSE_BASE_URL;
  if (!value) {
    return 'LANGFUSE_BASE_URL is not set. The Langfuse packages would otherwise send the keys to Langfuse Cloud. Set it to your Langfuse server.';
  }
  if (value.trim().toLowerCase().startsWith('http://')) {
    let host = '';
    try {
      host = new URL(value.trim()).hostname;
    } catch {
      host = '';
    }
    if (!LOOPBACK_HOSTS.includes(host)) {
      return 'LANGFUSE_BASE_URL uses http:// with a host that is not localhost, 127.0.0.1, or [::1]. The runner would send the keys in cleartext. Use https:// or a local server.';
    }
  }
  return null;
}

// A bare package name would also resolve from every parent folder, so check the own install first.
function requireOwnInstall() {
  const { dependencies } = JSON.parse(readFileSync(join(HERE, 'package.json'), 'utf8'));
  for (const name of Object.keys(dependencies)) {
    if (!existsSync(join(HERE, 'node_modules', name, 'package.json'))) throw new Error('not installed');
  }
}

// The import error stays out of the message, because it can echo a path or a value from env.
export async function loadClient(env, modulePath) {
  let mod;
  try {
    if (!modulePath) requireOwnInstall();
    mod = await import(pathToFileURL(modulePath || join(HERE, 'sdk.mjs')).href);
  } catch {
    throw new Error(`The Langfuse packages did not load. ${INSTALL_HINT}`);
  }
  return mod.createClient({
    publicKey: env.LANGFUSE_PUBLIC_KEY,
    secretKey: env.LANGFUSE_SECRET_KEY,
    baseUrl: String(env.LANGFUSE_BASE_URL || '').trim().replace(/\/+$/, ''),
  });
}

// Returns the rubric items of one row that hold a value, in a fixed order.
function scoresFor(row) {
  const items = [['workflow', row.score]];
  if (row.criteria && row.criteria.total > 0) {
    items.push(['criteria', (row.criteria.met / row.criteria.total) * 100]);
  }
  items.push(['tool_calls', row.toolCalls], ['tokens', row.tokens], ['cost_usd', row.costUsd]);
  return items.filter(([, value]) => value !== null && value !== undefined);
}

// A 207 response holds the counts and the server messages. A 202 response holds neither.
function rejectionOf(response) {
  const errors = Array.isArray(response?.errors) ? response.errors : [];
  const rejected = Number(response?.rejected) || errors.length;
  if (rejected === 0) return null;
  const messages = [...new Set(errors.map((error) => error?.message).filter(Boolean))];
  return `Langfuse rejected ${rejected} score${rejected === 1 ? '' : 's'}: ${messages.join('; ') || 'no message'}`;
}

// Throws when a request fails or Langfuse rejects any event.
export async function reportRun(client, run) {
  const { skill, skillCommit, model, rows } = run;
  if (rows.length === 0) return 0;
  const runName = `${skill}@${skillCommit.slice(0, 7)}-${model}`;
  try {
    await client.createDataset(DATASET_NAME);
    const scores = [];
    for (const row of rows) {
      const item = await client.createDatasetItem({ datasetName: DATASET_NAME, id: row.name, input: { brief: row.name } });
      const { traceId } = await client.recordItem({
        runName,
        item,
        name: row.name,
        tags: [`skill:${skill}`, `commit:${skillCommit}`, `model:${model}`],
        metadata: { skill, skillCommit, model, note: row.note },
        output: { score: row.score, note: row.note },
      });
      for (const [name, value] of scoresFor(row)) {
        scores.push({ id: `${traceId}-${name}`, traceId, name, value, dataType: 'NUMERIC' });
      }
    }
    await client.flushTraces();
    const rejection = rejectionOf(await client.createScores(scores));
    if (rejection) throw new Error(rejection);
    return rows.length;
  } finally {
    await client.shutdown();
  }
}
