---
name: no-magic-values
description: Constants and de-duplication enforcement. Use when writing or reviewing any code in this repo.
---

# No Magic Values

- No magic numbers, no magic strings: every meaningful literal is a named constant in one searchable home
  - design tokens in lib/core/theme, app constants / storage keys / route names in lib/core/constants
  - env keys and defaults in lib/core/config, feature rules in the feature *_constants.dart
  - user text only in l10n ARB files, never inline literals in views
- No duplication: a rule, widget pattern or calculation lives in exactly one place; second use means extract and share
- Exceptions: 0, 1, -1 in obvious arithmetic, and the literal inside its own constant definition
- Comments are rare: one short line at most, only when the code cannot explain itself. No blocks, no commented-out code
- Gate: `python3 scripts/check_architecture.py` must pass; it scans lib/ for magic values, layer violations and file size
