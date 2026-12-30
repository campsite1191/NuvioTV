#!/usr/bin/env bash
set -euo pipefail

upstream_dir="${1:?Usage: apply-patches.sh <upstream-dir> <patches-dir>}"
patches_dir="${2:?Usage: apply-patches.sh <upstream-dir> <patches-dir>}"

export LC_ALL=C
shopt -s nullglob
patches=("$patches_dir"/*.patch)

if ((${#patches[@]} == 0)); then
  echo "No local patch files found; building upstream unchanged."
  exit 0
fi

for patch in "${patches[@]}"; do
  name=$(basename "$patch")
  echo "::group::Applying $name"
  if ! git -C "$upstream_dir" apply --check "$patch"; then
    echo "::error::Patch does not apply cleanly: $name"
    exit 1
  fi
  git -C "$upstream_dir" apply "$patch"
  echo "::endgroup::"
done
