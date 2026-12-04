#!/usr/bin/env sh
# Regenerates the client's API code from this server's OpenAPI document.
set -eu

server_dir=$(cd "$(dirname "$0")/.." && pwd)
client_dir="$server_dir/client/packages/polder_core"

spec=$(mktemp)
trap 'rm -f "$spec"' EXIT
(cd "$server_dir" && go run ./cmd/polder openapi) > "$spec"
cat "$spec" > "$client_dir/openapi/polder.json"
(
  cd "$client_dir"
  rm -rf lib/services/api/generated
  fvm dart run build_runner build
  fvm dart format --line-length=120 lib/services/api/generated lib/models
)
