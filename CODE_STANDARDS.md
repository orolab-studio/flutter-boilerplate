# Code standards

## Format

- `dart format` là nguồn sự thật duy nhất về format, line length 80.
- Chạy `make format` trước khi commit, hoặc bật format on save
  (`.vscode/settings.json` đã cấu hình sẵn, kèm organize imports và
  fix all). `.editorconfig` khóa indent 2, LF, final newline.
- CI và pre-commit hook chạy format ở chế độ check, lệch format là đỏ.

## Lint

- `analysis_options.yaml` liệt kê tường minh 167 lint rule (không ẩn
  mặc định), gồm flutter_lints cộng bộ rule chặt:
  strict casts/inference/raw types, package imports, single quotes,
  sort constructors, final locals/fields, unawaited futures,
  type annotate public APIs, và các rule dọn code thừa.
- `flutter analyze --fatal-infos --fatal-warnings` phải sạch 0 issue
  mới được merge, info cũng tính là đỏ.
- Không tắt lint bằng ignore tràn lan. Ignore một dòng phải kèm lý do
  trong cùng dòng hoặc dòng trên.

## Không magic value

Mọi literal có nghĩa phải là constant có tên, ở một nhà duy nhất:

- Design token (màu, spacing, radius, duration, cỡ chữ):
  `lib/core/theme/`.
- Hằng số app, storage key, route name, asset path:
  `lib/core/constants/`.
- Khóa env và giá trị mặc định theo môi trường: `lib/core/config/`.
- Rule riêng của feature: `<feature>_constants.dart` trong feature đó.
- Text người dùng thấy: chỉ qua l10n ARB, không literal trong view.

Ngoại lệ: 0, 1, -1 trong phép tính hiển nhiên, và literal nằm trong
chính định nghĩa constant.

`scripts/check_architecture.py` enforce tự động: quét `lib/` tìm số
và chuỗi literal ngoài nhà constants, kiểm chiều phụ thuộc giữa các
lớp, domain thuần Dart, và giới hạn độ dài file. Gate này chạy trong
`make check`, pre-commit hook và CI.

## Độ dài file

- Trần cứng: không file code nào quá 300 dòng, kể cả test và script.
- File logic tối đa 200 dòng, file UI tối đa 300 dòng.
- Vượt trần là tách widget hoặc tách class, không nới trần.

## Comment

- Ít nhất có thể. Tên rõ thay cho comment.
- Cần comment thì một dòng ngắn, nói vì sao, không nhắc lại code.
- Không comment block dài, không để code comment-out.

## Test

- Use case và view model có unit test với fake repository viết tay
  trong `test/helpers/fakes.dart`, không cần mock framework.
- Mỗi màn hình chính có ít nhất một widget test render thật.
- Test đặt gương theo cây `lib/`: `test/features/<feature>/...`.

## Git

- Conventional Commits, hook `commit-msg` kiểm tra:
  `feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `test:`, `ci:`...
- Một thay đổi logic một commit.
- Pre-commit chạy format check và architecture check. Pre-push chạy test.
- Bật hooks một lần: `git config core.hooksPath .githooks`
  (`make setup` đã làm).
