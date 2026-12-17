import 'package:flutter_boilerplate/core/errors/result.dart';
import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';
import 'package:flutter_boilerplate/features/settings/domain/repositories/settings_repository.dart';

final class GetAppSettings {
  const GetAppSettings(this._settingsRepository);

  final SettingsRepository _settingsRepository;

  Future<Result<AppSettings>> call() {
    return _settingsRepository.loadSettings();
  }
}
