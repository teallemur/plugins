#!/usr/bin/env bash
# Runs the cases in evals/ with claude plugin eval, which reads cases only
# from inside the plugin folder. The cases must not ship with the plugin, so
# they are joined to a temporary copy of it. Extra arguments go to
# claude plugin eval, such as --model haiku.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

cp -R "$root/plugins/teallemur" "$work/teallemur"
mkdir "$work/teallemur/evals"
(cd "$root/evals" && tar --exclude=./results -cf - .) | tar -xf - -C "$work/teallemur/evals"

out="$root/evals/results/$(date -u +%Y%m%dT%H%M%SZ)"
mkdir -p "$out"
claude plugin eval "$work/teallemur" --no-publish --trust-plugin --scaffold \
  --allow-tools Write Edit \
  --output-dir "$out" --report "$out/report.html" --json "$out/result.json" "$@"
