#!/usr/bin/env bash
set -euo pipefail

channel=${1:?channel}
version=${2:?version}
build=${3:?build number}
tag=${4:?release tag}
shift 4
[ $# -gt 0 ] || { echo "no <target>=<file> assets given" >&2; exit 1; }

if [ -z "${UPDATE_SIGNING_KEY:-}" ]; then
  echo "UPDATE_SIGNING_KEY is not set; clients can't verify an unsigned update manifest" >&2
  exit 1
fi

assets='{}'
for pair in "$@"; do
  target=${pair%%=*}
  file=${pair#*=}
  [ -f "$file" ] || { echo "missing $target asset $file" >&2; exit 1; }
  assets=$(jq \
    --arg target "$target" \
    --arg name "$(basename "$file")" \
    --arg sha256 "$(openssl dgst -sha256 -r "$file" | cut -d ' ' -f1)" \
    --argjson size "$(wc -c < "$file" | tr -d ' ')" \
    '. + {($target): {name: $name, sha256: $sha256, size: $size}}' <<< "$assets")
done

jq -n \
  --arg channel "$channel" \
  --arg version "$version" \
  --argjson build "$build" \
  --arg tag "$tag" \
  --arg commit "${GITHUB_SHA:-}" \
  --arg notesUrl "https://github.com/DonutWare/Polder/releases/tag/$tag" \
  --argjson assets "$assets" \
  '{channel: $channel, version: $version, build: $build, tag: $tag, commit: $commit, notesUrl: $notesUrl,
    assets: $assets}' > update.json

key=$(mktemp)
trap 'rm -f "$key"' EXIT
printf '%s\n' "$UPDATE_SIGNING_KEY" > "$key"
openssl pkeyutl -sign -inkey "$key" -rawin -in update.json | openssl base64 -A > update.json.sig
