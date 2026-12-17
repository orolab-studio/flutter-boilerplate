import 'package:flutter_boilerplate/features/settings/settings_constants.dart';

enum ThemeModeOption {
  system(SettingsConstants.themeModeSystemValue),
  light(SettingsConstants.themeModeLightValue),
  dark(SettingsConstants.themeModeDarkValue);

  const ThemeModeOption(this.storageValue);

  final String storageValue;

  static ThemeModeOption fromStorageValue(String? value) {
    for (final ThemeModeOption option in ThemeModeOption.values) {
      if (option.storageValue == value) {
        return option;
      }
    }
    return ThemeModeOption.system;
  }
}

enum LanguageOption {
  system(SettingsConstants.languageSystemValue),
  english(SettingsConstants.languageEnglishCode),
  vietnamese(SettingsConstants.languageVietnameseCode);

  const LanguageOption(this.storageValue);

  final String storageValue;

  String? get languageCode {
    return this == LanguageOption.system ? null : storageValue;
  }

  static LanguageOption fromStorageValue(String? value) {
    for (final LanguageOption option in LanguageOption.values) {
      if (option.storageValue == value) {
        return option;
      }
    }
    return LanguageOption.system;
  }
}

final class AppSettings {
  const AppSettings({
    this.themeModeOption = ThemeModeOption.system,
    this.languageOption = LanguageOption.system,
  });

  final ThemeModeOption themeModeOption;
  final LanguageOption languageOption;

  AppSettings copyWith({
    ThemeModeOption? themeModeOption,
    LanguageOption? languageOption,
  }) {
    return AppSettings(
      themeModeOption: themeModeOption ?? this.themeModeOption,
      languageOption: languageOption ?? this.languageOption,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is AppSettings &&
        other.themeModeOption == themeModeOption &&
        other.languageOption == languageOption;
  }

  @override
  int get hashCode => Object.hash(themeModeOption, languageOption);
}
