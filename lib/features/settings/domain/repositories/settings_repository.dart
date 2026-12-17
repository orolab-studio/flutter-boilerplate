import 'package:flutter_boilerplate/core/errors/result.dart';
import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';

abstract interface class SettingsRepository {
  Future<Result<AppSettings>> loadSettings();

  Future<Result<AppSettings>> saveSettings(AppSettings settings);
}
