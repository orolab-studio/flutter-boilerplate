import 'package:flutter_boilerplate/core/errors/app_failure.dart';
import 'package:flutter_boilerplate/core/errors/result.dart';
import 'package:flutter_boilerplate/features/home/domain/entities/home_summary.dart';
import 'package:flutter_boilerplate/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';
import 'package:flutter_boilerplate/features/settings/domain/repositories/settings_repository.dart';

final class FakeHomeRepository implements HomeRepository {
  FakeHomeRepository({this.summary = const HomeSummary(visitCount: 1)});

  final HomeSummary summary;
  bool shouldFail = false;

  @override
  Future<Result<HomeSummary>> loadHomeSummary() async {
    if (shouldFail) {
      return const Failure<HomeSummary>(StorageFailure());
    }
    return Success<HomeSummary>(summary);
  }
}

final class FakeSettingsRepository implements SettingsRepository {
  FakeSettingsRepository({this.storedSettings = const AppSettings()});

  AppSettings storedSettings;
  bool shouldFailOnSave = false;

  @override
  Future<Result<AppSettings>> loadSettings() async {
    return Success<AppSettings>(storedSettings);
  }

  @override
  Future<Result<AppSettings>> saveSettings(AppSettings settings) async {
    if (shouldFailOnSave) {
      return const Failure<AppSettings>(StorageFailure());
    }
    storedSettings = settings;
    return Success<AppSettings>(settings);
  }
}
