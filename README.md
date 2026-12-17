# Flutter Boilerplate

Boilerplate Flutter chuẩn để dựng app mới: Clean Architecture theo
feature, MVVM ở presentation, Provider cho state, env theo môi trường,
format và lint chặt, không magic string, không magic number, hỗ trợ
đầy đủ Android và iOS, kèm agent handoff kit để agent nào vào cũng
làm tiếp được.

## Bắt đầu nhanh

```bash
make setup
make run-dev
```

`make setup` chạy `flutter pub get` và gắn git hooks trong `.githooks`.
Chạy tay từng môi trường:

```bash
bash scripts/run_development.sh
bash scripts/run_staging.sh
bash scripts/run_production.sh
```

Mỗi script dùng entry point riêng (`lib/main_development.dart`...) và
file env riêng (`env/development.env`, thiếu thì dùng bản `.example`).

## Đổi tên thành app thật

```bash
python3 scripts/rename_app.py \
  --package-name my_app \
  --display-name "My App" \
  --android-id com.acme.my_app \
  --ios-id com.acme.myApp
flutter pub get
make check
```

Script đổi package Dart, applicationId Android (kèm thư mục Kotlin),
bundle id iOS và tên hiển thị.

## Cấu trúc

```text
lib/
  main.dart                  entry mặc định (development)
  main_development.dart      entry theo môi trường
  main_staging.dart
  main_production.dart
  app/                       composition root: App, bootstrap, providers, router
  core/
    config/                  AppEnvironment, AppConfig, EnvKeys
    constants/               AppConstants, StorageKeys, RouteNames, AssetPaths
    errors/                  AppFailure, Result
    logging/                 AppLogger
    state/                   ViewState
    theme/                   design tokens + AppTheme
    widgets/                 widget dùng chung
    extensions/ utils/
  features/
    home/                    feature mẫu đọc dữ liệu local
      domain/                entity, repository interface, use case (Dart thuần)
      data/                  model, data source, repository impl
      presentation/          ViewModel (ChangeNotifier) + Screen
    settings/                feature mẫu ghi dữ liệu: theme + ngôn ngữ
  l10n/                      ARB en + vi, gen-l10n
test/                        unit test use case, view model, widget test
env/                         *.env.example theo môi trường
scripts/                     quality gate, checker kiến trúc, rename
docs/continuity/             trạng thái cho agent handoff kit
```

Chi tiết luật: `ARCHITECTURE.md` và `CODE_STANDARDS.md`.
Thêm feature mới: `docs/NEW_FEATURE.md`.
Env: `docs/ENVIRONMENT.md`. Phát hành: `docs/RELEASE.md`.

## Quality gate

```bash
make check
```

Chạy đủ 4 bước, đỏ bước nào dừng bước đó:

1. `dart format --set-exit-if-changed` trên `lib` và `test`.
2. `scripts/check_architecture.py`: domain thuần Dart, chiều phụ
   thuộc đúng, không magic number/string ngoài nhà constants, giới
   hạn độ dài file.
3. `flutter analyze` với lint chặt trong `analysis_options.yaml`.
4. `flutter test`.

CI trong `.github/workflows/ci.yml` chạy gate này cộng build Android
APK và build iOS không codesign.

## Agent handoff kit

Repo đã apply agent handoff kit: `AGENTS.md` là protocol duy nhất,
`CLAUDE.md` và `.cursor/rules/continuity.mdc` chỉ là pointer, roles ở
`.agents/agents/`, skills ở `.agents/skills/` (continue, handoff,
plan, bootstrap, roles, clean-arch, no-magic-values), trạng thái sống
ở `docs/continuity/`. Nói `continue` hoặc `làm tiếp` là agent chạy
đúng protocol.

MCP đã cấu hình sẵn hai server: Dart (toolchain Flutter) và Context7
(`https://mcp.context7.com/mcp`, tra tài liệu thư viện bản mới nhất,
không cần key ở mức rate limit thấp). Claude Code đọc `.mcp.json`,
Cursor đọc `.cursor/mcp.json`.
