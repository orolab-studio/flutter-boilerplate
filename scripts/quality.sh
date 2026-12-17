#!/usr/bin/env bash
# Full quality gate: format check, architecture check, analyze, test.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if ! command -v flutter >/dev/null 2>&1; then
  echo "flutter not on PATH; skipping quality gate" >&2
  exit 0
fi

dart format --output=none --set-exit-if-changed lib test
python3 scripts/check_architecture.py
flutter analyze --fatal-infos --fatal-warnings
flutter test
