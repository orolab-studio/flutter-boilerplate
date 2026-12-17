import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';

final class AppSettingsModel {
  const AppSettingsModel({
    required this.themeModeValue,
    required this.languageValue,
  });

  factory AppSettingsModel.fromEntity(AppSettings settings) {
    return AppSettingsModel(
      themeModeValue: settings.themeModeOption.storageValue,
      languageValue: settings.languageOption.storageValue,
    );
  }

  final String themeModeValue;
  final String languageValue;

  AppSettings toEntity() {
    return AppSettings(
      themeModeOption: ThemeModeOption.fromStorageValue(themeModeValue),
      languageOption: LanguageOption.fromStorageValue(languageValue),
    );
  }
}
