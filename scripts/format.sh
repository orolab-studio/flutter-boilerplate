#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
if ! command -v dart >/dev/null 2>&1; then
  echo "dart not on PATH; skipping format" >&2
  exit 0
fi
dart format lib test
