#!/usr/bin/env node
/**
 * billing-failure.mjs: finds a GitHub Actions billing failure in check annotations (feature 0000881, ADR-0404).
 *
 * GitHub stops every job when recent account payments have failed or the spending limit is too low.
 * The merge queue and the activate script call `billingNote` when a check fails, so their stop line names the
 * cause and quotes the GitHub message. The quote is data. Nothing here runs it.
 *
 * Exports:
 *   findBillingFailure(text)  the billing sentence of `text`, cut to 300 characters, or an empty string
 *   billingNote(gh, sha)      ` GitHub Actions billing failure: "{message}"` or an empty string.
 *                             `gh` takes an argument array and returns stdout. It may throw.
 */

const BILLING = /recent account payments have failed|spending limit needs to be increased/i;
const FAILED = new Set(["failure", "cancelled", "timed_out", "startup_failure", "action_required"]);
const MAX_QUOTE = 300;
const MAX_RUNS = 10;

/** Strip control characters, then return the sentence that holds the billing text, cut to 300 characters. */
export function findBillingFailure(text) {
  const clean = String(text ?? "").replace(/[\u0000-\u001f\u007f]/g, " ").replace(/\s+/g, " ").trim();
  const m = clean.match(BILLING);
  if (!m) return "";
  const before = clean.lastIndexOf(". ", m.index);
  const from = before === -1 ? 0 : before + 2;
  return clean.slice(from, from + MAX_QUOTE).trim();
}

/** Read the annotations of each failed check run of `sha`. Returns the stop-line note, or an empty string. */
export function billingNote(gh, sha) {
  if (!/^[0-9a-f]{40}$/i.test(String(sha))) return "";
  try {
    const runs = JSON.parse(gh(["api", `repos/{owner}/{repo}/commits/${sha}/check-runs`])).check_runs;
    if (!Array.isArray(runs)) return "";
    for (const run of runs.filter((r) => FAILED.has(r.conclusion) && /^\d+$/.test(String(r.id))).slice(0, MAX_RUNS)) {
      const notes = JSON.parse(gh(["api", `repos/{owner}/{repo}/check-runs/${run.id}/annotations`]));
      if (!Array.isArray(notes)) continue;
      for (const note of notes) {
        const quote = findBillingFailure(note && note.message);
        if (quote) return ` GitHub Actions billing failure: "${quote}"`;
      }
    }
  } catch {
    return "";
  }
  return "";
}
