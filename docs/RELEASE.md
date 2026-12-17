# Release

## Android

1. Tạo keystore release và giữ ngoài repo.
2. Copy `android/key.properties.example` thành `android/key.properties`
   rồi điền đường dẫn và mật khẩu. File này đã bị gitignore.
3. `build.gradle.kts` tự dùng signing release khi có
   `key.properties`, thiếu thì rơi về debug signing để build thử.
4. Build bản store:

```bash
flutter build appbundle --release \
  -t lib/main_production.dart \
  --dart-define-from-file=env/production.env
```

Trước khi lên store: đổi applicationId bằng `scripts/rename_app.py`,
thay icon trong `android/app/src/main/res`, kiểm tra `version` trong
`pubspec.yaml`.

## iOS

1. Mở `ios/Runner.xcworkspace` bằng Xcode, chọn team signing và
   bundle id thật (hoặc đổi trước bằng `scripts/rename_app.py`).
2. Thay icon trong `ios/Runner/Assets.xcassets`.
3. Build kiểm tra không codesign:

```bash
flutter build ios --release --no-codesign \
  -t lib/main_production.dart \
  --dart-define-from-file=env/production.env
```

4. Archive và upload bằng Xcode hoặc `flutter build ipa` khi đã có
   chứng chỉ và provisioning profile.

Deployment target mặc định theo scaffold Flutter hiện tại. Nâng hoặc
hạ target thì sửa cả `ios/Podfile` (nếu có) và project settings, rồi
build lại iOS để xác nhận.
