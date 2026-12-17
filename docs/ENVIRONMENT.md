# Environment

Ba môi trường, ba entry point, ba file env:

| Môi trường | Entry point | File env |
| --- | --- | --- |
| development | `lib/main_development.dart` | `env/development.env` |
| staging | `lib/main_staging.dart` | `env/staging.env` |
| production | `lib/main_production.dart` | `env/production.env` |

`lib/main.dart` mặc định là development cho lần chạy nhanh đầu tiên.

## Cách hoạt động

Giá trị env được nạp lúc build bằng `--dart-define-from-file`, đọc
trong code qua `String.fromEnvironment`, `int.fromEnvironment`,
`bool.fromEnvironment` tại một nơi duy nhất là `AppConfig`. Không nơi
nào khác trong app đọc env trực tiếp.

Khóa hiện có (định nghĩa ở `lib/core/config/env_keys.dart`):

- `APP_ENV`: development, staging hoặc production.
- `APP_NAME`: tên hiển thị trong app.
- `API_BASE_URL`: bắt buộc ở production, phải bắt đầu bằng https.
- `API_TIMEOUT_SECONDS`: timeout mặc định cho API.
- `ENABLE_LOGGING`: bật log debug.

`AppConfig.validate()` chạy ngay khi khởi động. Config sai thì app
hiện màn hình lỗi cấu hình thay vì chạy tiếp với giá trị hỏng.

## Quy tắc an toàn

- Giá trị env bị compile thẳng vào binary. Tuyệt đối không để secret,
  API key riêng, mật khẩu hay token trong file env.
- Chỉ commit bản `*.env.example`. File `env/*.env` thật đã nằm trong
  `.gitignore`.
- Thêm khóa mới: khai trong `EnvKeys`, đọc trong `AppConfig`, thêm vào
  cả ba file example và bảng ở trên, cùng một commit.
