#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: $0 <bug-folder>" >&2
  exit 1
}

if [[ $# -ne 1 ]]; then
  usage
fi

BUG_DIR="$1"

if [[ ! -d "$BUG_DIR" ]]; then
  echo "ERROR: Folder not found: $BUG_DIR" >&2
  exit 1
fi

errors=0

# Check naming convention if under bugs/
if [[ "$BUG_DIR" == bugs/* ]]; then
  base="${BUG_DIR#bugs/}"
  if [[ ! "$base" =~ ^[0-9]{8}-[a-z0-9-]+$ ]]; then
    echo "ERROR: Folder name should match bugs/YYYYMMDD-short-title" >&2
    errors=1
  fi
fi

required_files=("README.md" "metadata.yml")
for f in "${required_files[@]}"; do
  if [[ ! -f "$BUG_DIR/$f" ]]; then
    echo "ERROR: Missing required file: $BUG_DIR/$f" >&2
    errors=1
  fi
done

metadata="$BUG_DIR/metadata.yml"
if [[ -f "$metadata" ]]; then
  required_keys=(
    "issue_id"
    "title"
    "component"
    "severity"
    "status"
    "repro_status"
    "confirmed_by"
    "confirmed_at"
    "version_range"
    "tags"
  )

  for k in "${required_keys[@]}"; do
    if ! grep -Eq "^${k}:" "$metadata"; then
      echo "ERROR: metadata.yml missing key: $k" >&2
      errors=1
    fi
  done
else
  echo "ERROR: metadata.yml not found: $metadata" >&2
  errors=1
fi

if [[ $errors -ne 0 ]]; then
  exit 1
fi

echo "OK: $BUG_DIR"
