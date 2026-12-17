# Decisions

## D1 - Clean Architecture + MVVM + Provider
- date: 2026-12-17
- decision: Feature-first Clean Architecture as the frame, MVVM in presentation, Provider only for state. No Bloc, no GetX, no service locator.
- why: Clean Architecture alone does not define screen state; flat MVVM leaks storage and plugins into view models as the app grows.

## D2 - Env through dart-define-from-file
- date: 2026-12-17
- decision: Three entry points and env files (development, staging, production), read once in AppConfig and validated at startup. No flutter_dotenv runtime dependency.
- why: Values are compile-time constants, config errors fail fast, and no secret can hide in a runtime file. Env values compile into the binary, so secrets are forbidden there.

## D3 - No magic values enforced by script
- date: 2026-12-17
- decision: scripts/check_architecture.py scans lib/ for magic numbers and strings outside constant homes, layer violations and file size. It runs in make check, pre-commit and CI.
- why: A written rule drifts; a red gate does not.

## D4 - Errors as Result + AppFailure
- date: 2026-12-17
- decision: Repositories return Result<T>; exceptions are caught in data and mapped to AppFailure.
- why: View models handle success and failure explicitly, domain stays pure Dart.
