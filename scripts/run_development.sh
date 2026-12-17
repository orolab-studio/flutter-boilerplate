#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
ENV_FILE="env/development.env"
if [[ ! -f "$ENV_FILE" ]]; then
  echo "missing $ENV_FILE, using env/development.env.example" >&2
  ENV_FILE="env/development.env.example"
fi
flutter run -t lib/main_development.dart --dart-define-from-file="$ENV_FILE" "$@"
