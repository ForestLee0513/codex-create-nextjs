#!/usr/bin/env bash

set -euo pipefail

# Run this script from the project directory whose .env contains BACKEND_API.
base_url="${BACKEND_API:-}"
if [[ -z "$base_url" && -f .env ]]; then
  while IFS= read -r line || [[ -n "$line" ]]; do
    line=${line%$'\r'}
    [[ "$line" =~ ^[[:space:]]*BACKEND_API[[:space:]]*= ]] || continue
    base_url=${line#*=}
    base_url=${base_url#"${base_url%%[![:space:]]*}"}
    base_url=${base_url%"${base_url##*[![:space:]]}"}
    if [[ "$base_url" == \"*\" && "$base_url" == *\" ]]; then
      base_url=${base_url:1:${#base_url}-2}
    elif [[ "$base_url" == \'*\' && "$base_url" == *\' ]]; then
      base_url=${base_url:1:${#base_url}-2}
    fi
    break
  done < .env
fi

base_url=${base_url:-http://localhost:8000}
base_url=${base_url%/}
openapi_url="${base_url}/openapi.json"

date_dir="openapi/$(date +%F)"
mkdir -p "$date_dir"

version=1
while [[ -e "$date_dir/openapi_v${version}.json" ]]; do
  ((version += 1))
done

output="$date_dir/openapi_v${version}.json"
tmp_file=$(mktemp "$date_dir/.openapi_v${version}.XXXXXX")
trap 'rm -f "$tmp_file"' EXIT

if ! curl --fail --silent --show-error "$openapi_url" --output "$tmp_file"; then
  printf 'OpenAPI 가져오기에 실패했습니다: %s\n' "$openapi_url" >&2
  exit 1
fi

mv "$tmp_file" "$output"
trap - EXIT
printf 'OpenAPI 저장 완료: %s\n' "$output"
