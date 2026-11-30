#!/usr/bin/env bash
set -euo pipefail

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
binary="$repo_dir/build/eZeus"
data_dir="$repo_dir/build/game/app/eZeus-0.8.2-beta"

if [[ ! -x "$binary" ]]; then
    printf 'Build eZeus first. Expected an executable at %s\n' "$binary" >&2
    exit 1
fi

if [[ ! -s "$data_dir/interface.e" ]]; then
    printf 'The eZeus data pack is missing from %s\n' "$data_dir" >&2
    exit 1
fi

cd -- "$data_dir/Bin"
install -C -m 0755 -- "$binary" ./eZeus
exec ./eZeus "$@"
