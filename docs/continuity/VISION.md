# Vision

## One-liner
A production-grade Flutter boilerplate so the next app starts from a
clean, enforced standard instead of a blank counter app.

## Audience
Thien and any agent lane building the next Flutter app (Android + iOS).

## Problem
Every new app re-decides architecture, env handling, format, lint and
naming, and the decisions drift between projects and agents.

## Outcome
Clone, rename with scripts/rename_app.py, and build features on
Clean Architecture + MVVM + Provider with the quality gate already red
on violations: format, architecture, no magic values, analyze, test.

## Non-goals
- No backend, auth, payments or ads baked in; add per product.
- No state package beyond Provider, no service locator.
- No secrets in env files; env values compile into the binary.

## Constraints
- Android and iOS both supported from day one.
- Code and identifiers in English; user text through l10n (en + vi).
- No code file over 300 lines; logic files <= 200 lines.

## Open questions
- Which product clones this first, and what is its real app id?
