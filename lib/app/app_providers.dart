import 'package:flutter_boilerplate/core/config/app_config.dart';
import 'package:flutter_boilerplate/core/logging/app_logger.dart';
import 'package:flutter_boilerplate/features/home/data/datasources/home_local_data_source.dart';
import 'package:flutter_boilerplate/features/home/data/repositories/home_repository_impl.dart';
import 'package:flutter_boilerplate/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_boilerplate/features/home/domain/usecases/get_home_summary.dart';
import 'package:flutter_boilerplate/features/home/presentation/home_view_model.dart';
import 'package:flutter_boilerplate/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:flutter_boilerplate/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';
import 'package:flutter_boilerplate/features/settings/domain/repositories/settings_repository.dart';
import 'package:flutter_boilerplate/features/settings/domain/usecases/get_app_settings.dart';
import 'package:flutter_boilerplate/features/settings/domain/usecases/update_app_settings.dart';
import 'package:flutter_boilerplate/features/settings/presentation/settings_view_model.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract final class AppProviders {
  static SettingsRepository createSettingsRepository(
    SharedPreferences sharedPreferences,
  ) {
    return SettingsRepositoryImpl(
      SharedPreferencesSettingsLocalDataSource(sharedPreferences),
    );
  }

  static List<SingleChildWidget> build({
    required AppConfig config,
    required SharedPreferences sharedPreferences,
    required AppSettings initialSettings,
  }) {
    final SettingsRepository settingsRepository = createSettingsRepository(
      sharedPreferences,
    );
    final HomeRepository homeRepository = HomeRepositoryImpl(
      SharedPreferencesHomeLocalDataSource(sharedPreferences),
    );
    return <SingleChildWidget>[
      Provider<AppConfig>.value(value: config),
      Provider<AppLogger>.value(
        value: DebugAppLogger(isEnabled: config.isLoggingEnabled),
      ),
      ChangeNotifierProvider<SettingsViewModel>(
        create: (_) => SettingsViewModel(
          getAppSettings: GetAppSettings(settingsRepository),
          updateAppSettings: UpdateAppSettings(settingsRepository),
          initialSettings: initialSettings,
        ),
      ),
      ChangeNotifierProvider<HomeViewModel>(
        create: (_) =>
            HomeViewModel(getHomeSummary: GetHomeSummary(homeRepository)),
      ),
    ];
  }
}
