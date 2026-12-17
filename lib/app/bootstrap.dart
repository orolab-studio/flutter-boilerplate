import 'package:flutter_boilerplate/app/app.dart';
import 'package:flutter_boilerplate/app/app_providers.dart';
import 'package:flutter_boilerplate/core/config/app_config.dart';
import 'package:flutter_boilerplate/core/config/app_environment.dart';
import 'package:flutter_boilerplate/core/constants/app_constants.dart';
import 'package:flutter_boilerplate/core/errors/result.dart';
import 'package:flutter_boilerplate/core/theme/app_spacing.dart';
import 'package:flutter_boilerplate/core/theme/app_theme.dart';
import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';
import 'package:flutter_boilerplate/features/settings/domain/repositories/settings_repository.dart';
import 'package:flutter_boilerplate/features/settings/domain/usecases/get_app_settings.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> bootstrap(AppEnvironment fallbackEnvironment) async {
  WidgetsFlutterBinding.ensureInitialized();
  final AppConfig config;
  try {
    config = AppConfig.fromEnvironment(fallbackEnvironment);
  } on FormatException catch (error) {
    runApp(ConfigErrorApp(message: error.message));
    return;
  }
  final SharedPreferences sharedPreferences =
      await SharedPreferences.getInstance();
  final SettingsRepository settingsRepository =
      AppProviders.createSettingsRepository(sharedPreferences);
  final Result<AppSettings> settingsResult = await GetAppSettings(
    settingsRepository,
  )();
  final AppSettings initialSettings =
      settingsResult.valueOrNull ?? const AppSettings();
  runApp(
    MultiProvider(
      providers: AppProviders.build(
        config: config,
        sharedPreferences: sharedPreferences,
        initialSettings: initialSettings,
      ),
      child: const App(),
    ),
  );
}

final class ConfigErrorApp extends StatelessWidget {
  const ConfigErrorApp({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                AppConstants.configErrorTitle,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.medium),
              Text(message),
            ],
          ),
        ),
      ),
    );
  }
}
