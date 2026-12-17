import 'package:flutter/foundation.dart';
import 'package:flutter_boilerplate/core/errors/result.dart';
import 'package:flutter_boilerplate/core/state/view_state.dart';
import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';
import 'package:flutter_boilerplate/features/settings/domain/usecases/get_app_settings.dart';
import 'package:flutter_boilerplate/features/settings/domain/usecases/update_app_settings.dart';

final class SettingsViewModel extends ChangeNotifier {
  SettingsViewModel({
    required this._getAppSettings,
    required this._updateAppSettings,
    AppSettings initialSettings = const AppSettings(),
  }) : _settings = initialSettings;

  final GetAppSettings _getAppSettings;
  final UpdateAppSettings _updateAppSettings;

  AppSettings _settings;
  ViewState _viewState = ViewState.initial;

  AppSettings get settings => _settings;

  ViewState get viewState => _viewState;

  bool get isLoading => _viewState == ViewState.loading;

  Future<void> loadSettings() async {
    _viewState = ViewState.loading;
    notifyListeners();
    final Result<AppSettings> result = await _getAppSettings();
    final AppSettings? loadedSettings = result.valueOrNull;
    if (loadedSettings != null) {
      _settings = loadedSettings;
      _viewState = ViewState.loaded;
    } else {
      _viewState = ViewState.error;
    }
    notifyListeners();
  }

  Future<void> changeThemeModeOption(ThemeModeOption option) {
    return _saveSettings(_settings.copyWith(themeModeOption: option));
  }

  Future<void> changeLanguageOption(LanguageOption option) {
    return _saveSettings(_settings.copyWith(languageOption: option));
  }

  Future<void> _saveSettings(AppSettings nextSettings) async {
    final AppSettings previousSettings = _settings;
    _settings = nextSettings;
    notifyListeners();
    final Result<AppSettings> result = await _updateAppSettings(nextSettings);
    if (!result.isSuccess) {
      _settings = previousSettings;
      _viewState = ViewState.error;
      notifyListeners();
    }
  }
}
