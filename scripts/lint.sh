#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
if ! command -v flutter >/dev/null 2>&1; then
  echo "flutter not on PATH; skipping lint" >&2
  exit 0
fi
python3 scripts/check_architecture.py
flutter analyze --fatal-infos --fatal-warnings
