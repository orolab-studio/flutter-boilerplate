import 'package:flutter_boilerplate/core/errors/app_failure.dart';
import 'package:flutter_boilerplate/core/errors/result.dart';
import 'package:flutter_boilerplate/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:flutter_boilerplate/features/settings/data/models/app_settings_model.dart';
import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';
import 'package:flutter_boilerplate/features/settings/domain/repositories/settings_repository.dart';

final class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._localDataSource);

  final SettingsLocalDataSource _localDataSource;

  @override
  Future<Result<AppSettings>> loadSettings() async {
    try {
      final AppSettingsModel settingsModel = await _localDataSource
          .readSettings();
      return Success<AppSettings>(settingsModel.toEntity());
    } on Exception {
      return const Failure<AppSettings>(StorageFailure());
    }
  }

  @override
  Future<Result<AppSettings>> saveSettings(AppSettings settings) async {
    try {
      await _localDataSource.writeSettings(
        AppSettingsModel.fromEntity(settings),
      );
      return Success<AppSettings>(settings);
    } on Exception {
      return const Failure<AppSettings>(StorageFailure());
    }
  }
}
