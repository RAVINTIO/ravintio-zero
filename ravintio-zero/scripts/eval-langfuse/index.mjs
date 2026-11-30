// Sends the results of one evaluation run to Langfuse (0000643 ADR-0375).
//
// The folder holds the only npm dependency in the pack. The default runner never loads this file.
// The runner loads it when the maintainer passes --langfuse. The package loads by dynamic import
// inside loadClient, so a missing install fails with one clear message. loadClient resolves the
// package from this folder's node_modules only, so a langfuse package in a parent folder never loads.
//
// Exports:
//   missingKeys(env)               names of the required key variables that env lacks
//   baseUrlProblem(env)            a message when LANGFUSE_BASEURL is unset or sends keys over remote http, else null
//   redact(text, env)              text with each key value replaced by [redacted]
//   loadClient(env, modulePath)    a Langfuse client, built from env
//   reportRun(client, run)         one trace per brief row, and the count of traces

import { existsSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';

const REQUIRED_KEYS = ['LANGFUSE_PUBLIC_KEY', 'LANGFUSE_SECRET_KEY'];
const DATASET_NAME = 'ravintio-skill-evaluation';
const HERE = dirname(fileURLToPath(import.meta.url));
const LOOPBACK_HOSTS = ['localhost', '127.0.0.1', '[::1]'];
const INSTALL_HINT = 'Run npm ci in ravintio-zero/scripts/eval-langfuse, then try again.';

export function missingKeys(env) {
  return REQUIRED_KEYS.filter((name) => !env[name]);
}

export function redact(text, env) {
  let result = String(text);
  for (const name of REQUIRED_KEYS) {
    if (env[name]) result = result.split(env[name]).join('[redacted]');
  }
  return result;
}

// Returns a message when the base URL would send the keys to Langfuse Cloud or over remote http. Else null.
// The message never holds the URL value, because a URL can carry a credential.
export function baseUrlProblem(env) {
  const value = env.LANGFUSE_BASEURL;
  if (!value) {
    return 'LANGFUSE_BASEURL is not set. The langfuse package would otherwise send the keys to Langfuse Cloud. Set it to your Langfuse server.';
  }
  if (value.trim().toLowerCase().startsWith('http://')) {
    let host = '';
    try {
      host = new URL(value.trim()).hostname;
    } catch {
      host = '';
    }
    if (!LOOPBACK_HOSTS.includes(host)) {
      return 'LANGFUSE_BASEURL uses http:// with a host that is not localhost, 127.0.0.1, or [::1]. The package would send the keys in cleartext. Use https:// or a local server.';
    }
  }
  return null;
}

// The import error stays out of the message, because it can echo a path or a value from env.
export async function loadClient(env, modulePath) {
  let mod;
  try {
    // The bare name would also resolve from every parent folder, so check the own install first.
    if (!modulePath && !existsSync(join(HERE, 'node_modules', 'langfuse', 'package.json'))) throw new Error('not installed');
    mod = await import(modulePath ? pathToFileURL(modulePath).href : 'langfuse');
  } catch {
    throw new Error(`The langfuse package did not load. ${INSTALL_HINT}`);
  }
  const options = {
    publicKey: env.LANGFUSE_PUBLIC_KEY,
    secretKey: env.LANGFUSE_SECRET_KEY,
  };
  if (env.LANGFUSE_BASEURL) options.baseUrl = env.LANGFUSE_BASEURL;
  return new mod.Langfuse(options);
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

export async function reportRun(client, run) {
  const { skill, skillCommit, model, rows } = run;
  if (rows.length === 0) return 0;
  const runName = `${skill}@${skillCommit.slice(0, 7)}-${model}`;
  await client.createDataset({ name: DATASET_NAME });
  for (const row of rows) {
    const trace = client.trace({
      name: row.name,
      tags: [`skill:${skill}`, `commit:${skillCommit}`, `model:${model}`],
      metadata: { skill, skillCommit, model, note: row.note },
    });
    for (const [name, value] of scoresFor(row)) {
      client.score({ traceId: trace.id, name, value });
    }
    await client.createDatasetItem({ datasetName: DATASET_NAME, id: row.name, input: { brief: row.name } });
    await client.createDatasetRunItem({ runName, datasetItemId: row.name, traceId: trace.id });
  }
  await client.flushAsync();
  return rows.length;
}
