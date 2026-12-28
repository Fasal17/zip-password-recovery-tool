#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
bash "$root/cracked" --help | grep -q 'Only use on archives you own'
if bash "$root/cracked" "$tmp/missing.zip" > "$tmp/output" 2>&1; then
  echo "Expected missing-file error" >&2
  exit 1
fi
grep -q 'zip file not found' "$tmp/output"
touch "$tmp/placeholder.zip" "$tmp/existing.txt"
if bash "$root/cracked" "$tmp/placeholder.zip" "$tmp/existing.txt" "$tmp/newdir" > "$tmp/output" 2>&1; then
  echo "Expected overwrite refusal" >&2
  exit 1
fi
grep -q 'Refusing to overwrite' "$tmp/output"
echo "Offline recovery CLI checks passed"
