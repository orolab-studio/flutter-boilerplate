import 'package:flutter_boilerplate/core/constants/storage_keys.dart';
import 'package:flutter_boilerplate/features/settings/data/models/app_settings_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class SettingsLocalDataSource {
  Future<AppSettingsModel> readSettings();

  Future<void> writeSettings(AppSettingsModel settingsModel);
}

final class SharedPreferencesSettingsLocalDataSource
    implements SettingsLocalDataSource {
  const SharedPreferencesSettingsLocalDataSource(this._sharedPreferences);

  final SharedPreferences _sharedPreferences;

  @override
  Future<AppSettingsModel> readSettings() async {
    return AppSettingsModel(
      themeModeValue:
          _sharedPreferences.getString(StorageKeys.settingsThemeMode) ?? '',
      languageValue:
          _sharedPreferences.getString(StorageKeys.settingsLanguageCode) ?? '',
    );
  }

  @override
  Future<void> writeSettings(AppSettingsModel settingsModel) async {
    await _sharedPreferences.setString(
      StorageKeys.settingsThemeMode,
      settingsModel.themeModeValue,
    );
    await _sharedPreferences.setString(
      StorageKeys.settingsLanguageCode,
      settingsModel.languageValue,
    );
  }
}
