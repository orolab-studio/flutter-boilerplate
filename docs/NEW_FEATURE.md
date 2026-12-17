# Thêm feature mới

Ví dụ feature `profile`. Tạo đúng cây này, không thêm lớp lạ:

```text
lib/features/profile/
  domain/
    entities/profile.dart
    repositories/profile_repository.dart
    usecases/get_profile.dart
  data/
    models/profile_model.dart
    datasources/profile_remote_data_source.dart
    repositories/profile_repository_impl.dart
  presentation/
    profile_view_model.dart
    profile_screen.dart
    widgets/
test/features/profile/
  profile_view_model_test.dart
```

Checklist:

1. Domain trước: entity thuần Dart, repository là abstract interface,
   mỗi use case một hành động, trả `Result<T>`.
2. Data implement contract. Plugin và HTTP chỉ import ở đây. Model
   chịu trách nhiệm map JSON hoặc storage sang entity.
3. Presentation: ViewModel extends ChangeNotifier, giữ `ViewState`,
   View chỉ render và chuyển intent. Text qua l10n, số và chuỗi qua
   constants hoặc theme token.
4. Wiring trong `lib/app/app_providers.dart`, route trong
   `RouteNames` và `AppRouter`.
5. Test view model với fake repository, widget test cho màn hình.
6. Chạy `make check`. Xanh cả format, architecture, analyze, test
   mới coi là xong.
