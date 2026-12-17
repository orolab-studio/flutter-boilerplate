#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
ENV_FILE="env/staging.env"
if [[ ! -f "$ENV_FILE" ]]; then
  echo "missing $ENV_FILE, using env/staging.env.example" >&2
  ENV_FILE="env/staging.env.example"
fi
flutter run -t lib/main_staging.dart --dart-define-from-file="$ENV_FILE" "$@"
