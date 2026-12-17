---
name: clean-arch
description: Clean Architecture + MVVM + Provider for this repo. Use for every Flutter code task - new features, screens, refactors.
---

# Clean Arch

Full rules in `ARCHITECTURE.md`. The short version:

- Feature-first: lib/core, lib/features/<feature>/{domain, data, presentation}, lib/app (composition root)
- Dependencies point inward only. Domain is pure Dart: entities, repository interfaces, use cases (one action each)
- Data implements domain contracts; plugins (storage, network, SDKs) are imported only from data and app
- Presentation is MVVM: ViewModel = ChangeNotifier, Provider only (no Bloc, no GetX), views render + forward intents
- Errors travel as Result<T> + AppFailure, never as exceptions across layers
- Names by feature, short and clear. no code file over 300 lines, logic files <= 200 lines
- New feature checklist: docs/NEW_FEATURE.md
