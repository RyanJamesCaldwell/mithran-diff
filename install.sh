#!/usr/bin/env sh
set -eu

repo_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
target_dir="${CODEX_HOME:-$HOME/.codex}/pets/mithran-diff"

mkdir -p "$target_dir"
cp "$repo_dir/pet/pet.json" "$target_dir/pet.json"
cp "$repo_dir/pet/spritesheet.webp" "$target_dir/spritesheet.webp"

printf 'Installed Mithran-diff to %s\n' "$target_dir"
