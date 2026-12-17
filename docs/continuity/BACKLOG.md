# Backlog

### T1 - Rename boilerplate for the first real product
- status: ready
- priority: 10
- acceptance: scripts/rename_app.py run with the real package name, display name, Android id and iOS id; make check green; store icon replaced on Android and iOS.

### T2 - Add the first real feature on the sample pattern
- status: ready
- priority: 20
- acceptance: feature follows docs/NEW_FEATURE.md (domain, data, presentation, wiring, tests) and make check is green.

### T3 - Wire the real API client in data layer
- status: ready
- priority: 30
- acceptance: HTTP client lives only in data, reads base URL and timeout from AppConfig, maps errors to AppFailure, has unit tests with a fake transport.
