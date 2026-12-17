# Status

- updated: 2026-12-17
- phase: building
- health: green
- active_task: T1
- next_action: Clone or rename this boilerplate for the first real product, then replace the sample home feature with the product home.

## Commands

- build: flutter build apk --debug -t lib/main_development.dart --dart-define-from-file=env/development.env.example
- test: bash scripts/test.sh
- lint: bash scripts/lint.sh

Format is `bash scripts/format.sh` (`dart format`). Lint runs the
architecture gate plus `flutter analyze`. The full gate is
`bash scripts/quality.sh` (format check, architecture, analyze, test).

## Where work stands

Boilerplate scaffolded 2026-12-17: Clean Architecture feature-first,
MVVM + Provider, three environments with env files, strict lint,
no-magic-values checker, sample home + settings features, en/vi l10n,
Android + iOS, CI, git hooks, agent handoff kit applied.
