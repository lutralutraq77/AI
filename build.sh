#!/usr/bin/env bash
# Builds every plugin into dist/, each in a folder that the dashboard can add. Run it on the server, or on
# a computer with the same Linux or an older one. Needs Rust.
set -euo pipefail
cd "$(dirname "$0")"
cargo build --release --locked
rm -rf dist
for from in plugins/*/; do
  to="dist/$(basename "$from")"
  mkdir -p "$to"
  cp -r "$from/plugin.yaml" "$from/web" "$to"
  rm -f "$to"/web/*.test.js
  cp "target/release/$(sed -n 's/^program: *//p' "$from/plugin.yaml")" "$to"
  echo "Built. Add it with: sudo mainlib plugin add $PWD/$to"
done
