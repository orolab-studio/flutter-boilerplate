# Architecture

Chuẩn chốt cho boilerplate này: Clean Architecture làm khung tổng,
MVVM nằm trong presentation, Provider giữ state. Lý do: Clean
Architecture thuần không định nghĩa màn hình giữ state kiểu gì, MVVM
phẳng để storage và plugin rò vào view model khi app lớn.

## Lớp và chiều phụ thuộc

Feature-first. Phụ thuộc chỉ hướng vào trong:
presentation -> domain <- data. Domain không biết Flutter, storage
hay network.

```text
lib/
  core/            constants, theme tokens, config, errors, widget chung
  features/
    <feature>/
      domain/      entity, repository interface, use case (Dart thuần)
      data/        repository impl, data source, model/DTO
      presentation/ view model (ChangeNotifier) + view (widget)
  app/             app shell, routing, Provider wiring (composition root)
```

- `domain/`: entity và use case, một use case một hành động
  (`GetHomeSummary`, `UpdateAppSettings`). Repository contract là
  abstract interface class ở đây.
- `data/`: implement contract của domain. Plugin (SharedPreferences,
  HTTP client, SDK) chỉ được import trong `data/` và `app/`.
- `presentation/`: MVVM. ViewModel là ChangeNotifier, View chỉ render
  state và chuyển intent, không chứa logic nghiệp vụ.
- `app/`: nơi duy nhất biết mọi lớp, wiring bằng một MultiProvider.
  Không service locator, không global mutable state.

Luồng dữ liệu: View (tap) -> ViewModel -> UseCase -> Repository
(interface ở domain, impl ở data) -> state mới -> View rebuild.
Lỗi đi qua `Result<T>` và `AppFailure`, không ném exception xuyên lớp.

## State management: Provider

- Chỉ dùng `provider`. Không Bloc, không GetX, không thêm state
  package thứ hai.
- ViewModel extends ChangeNotifier. View subscribe bằng
  `context.watch` hoặc Consumer, gửi intent bằng `context.read`.
- State màn hình dùng chung enum `ViewState`
  (initial, loading, loaded, error).

## OOP

- Một class một việc. Class logic trên khoảng 200 dòng là mùi, tách ra.
- Phụ thuộc vào abstraction giữa các lớp.
- Không god object, không logic trong widget, không state toàn cục.
- Tên tiếng Anh, tự giải thích. Comment hiếm, tối đa một dòng ngắn,
  không block, không code comment-out.

## Đặt tên theo feature

- Folder, file, class, spec đặt theo feature người dùng nhận được,
  ngắn 1 đến 3 từ, kebab-case cho folder, PascalCase cho class,
  camelCase cho member.
- Tên biến nói rõ chứa gì, viết đầy đủ, không viết tắt. Boolean đọc
  như câu hỏi: `isLoading`, `hasError`, `canSubmit`. Số kèm đơn vị:
  `apiTimeoutSeconds`, `visitCount`. Collection số nhiều.
- Tên hàm là cụm động từ rõ: `loadHomeSummary`, `changeThemeModeOption`.
  Cấm động từ mơ hồ đứng một mình như handle, process. Tên cần chữ
  "and" nghĩa là hàm làm hai việc, tách ra.

## Hygiene

- Không trùng lặp: một rule, một pattern widget, một phép tính chỉ
  tồn tại một nơi. Dùng lần hai là extract ra dùng chung.
- Không magic number, không magic string. Chi tiết và cách checker
  enforce ở `CODE_STANDARDS.md`.
