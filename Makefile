.PHONY: setup run-dev run-staging run-prod format format-check analyze test check build-apk build-ios

setup:
	flutter pub get
	git config core.hooksPath .githooks

run-dev:
	bash scripts/run_development.sh

run-staging:
	bash scripts/run_staging.sh

run-prod:
	bash scripts/run_production.sh

format:
	bash scripts/format.sh

format-check:
	dart format --output=none --set-exit-if-changed lib test

analyze:
	bash scripts/lint.sh

test:
	bash scripts/test.sh

check:
	bash scripts/quality.sh

build-apk:
	flutter build apk --release -t lib/main_production.dart --dart-define-from-file=env/production.env

build-ios:
	flutter build ios --release --no-codesign -t lib/main_production.dart --dart-define-from-file=env/production.env
