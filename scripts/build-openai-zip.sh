#!/usr/bin/env bash
# Builds OpenAI's upload zip from a commit or tag:
#
#   bash scripts/build-openai-zip.sh <ref> <out.zip>
#
# The zip's root is openai/ (plugin.json, mcp.json, assets/), with the plugin
# folder's skills/, README.md and LICENSE beside it, and nothing else of
# Claude's. Every file comes from <ref> byte for byte: the shared check fails
# unless plugin.json and mcp.json equal openai/'s, so never rewrite them.
# It builds in a separate git index, so the checkout is left as it is.
set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: bash scripts/build-openai-zip.sh <ref> <out.zip>" >&2
  exit 2
fi
ref=$1
out=$2
plugin=plugins/teallemur

commit=$(git rev-parse --verify --quiet "$ref^{commit}") || { echo "Not a commit: $ref" >&2; exit 1; }

index=$(mktemp)
trap 'rm -f "$index"' EXIT
rm -f "$index"
export GIT_INDEX_FILE=$index

git read-tree "$commit:openai"
git read-tree --prefix=skills/ "$commit:$plugin/skills"
for file in README.md LICENSE; do
  git update-index --add --cacheinfo "100644,$(git rev-parse "$commit:$plugin/$file"),$file"
done

mkdir -p "$(dirname "$out")"
rm -f "$out"
git archive --format=zip -o "$out" "$(git write-tree)"
echo "Built $out from $ref ($commit)."
