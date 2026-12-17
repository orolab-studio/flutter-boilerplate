import 'package:flutter_boilerplate/core/config/app_environment.dart';
import 'package:flutter_boilerplate/core/config/env_keys.dart';
import 'package:flutter_boilerplate/core/constants/app_constants.dart';

final class AppConfig {
  const AppConfig({
    required this.environment,
    required this.appName,
    required this.apiBaseUrl,
    required this.apiTimeout,
    required this.isLoggingEnabled,
  });

  factory AppConfig.fromEnvironment(AppEnvironment fallbackEnvironment) {
    const String environmentValue = String.fromEnvironment(
      EnvKeys.appEnvironment,
    );
    final AppEnvironment environment = environmentValue.isEmpty
        ? fallbackEnvironment
        : AppEnvironment.fromValue(environmentValue);
    const String appName = String.fromEnvironment(
      EnvKeys.appName,
      defaultValue: AppConstants.defaultAppName,
    );
    const String apiBaseUrl = String.fromEnvironment(EnvKeys.apiBaseUrl);
    const int apiTimeoutSeconds = int.fromEnvironment(
      EnvKeys.apiTimeoutSeconds,
      defaultValue: AppConstants.defaultApiTimeoutSeconds,
    );
    const bool isLoggingEnabled = bool.fromEnvironment(EnvKeys.enableLogging);
    final AppConfig config = AppConfig(
      environment: environment,
      appName: appName,
      apiBaseUrl: apiBaseUrl,
      apiTimeout: const Duration(seconds: apiTimeoutSeconds),
      isLoggingEnabled: isLoggingEnabled,
    );
    config.validate();
    return config;
  }

  final AppEnvironment environment;
  final String appName;
  final String apiBaseUrl;
  final Duration apiTimeout;
  final bool isLoggingEnabled;

  bool get hasApiBaseUrl => apiBaseUrl.isNotEmpty;

  void validate() {
    if (appName.trim().isEmpty) {
      throw const FormatException(AppConstants.configErrorEmptyAppName);
    }
    if (apiTimeout.inSeconds <= 0) {
      throw const FormatException(AppConstants.configErrorInvalidTimeout);
    }
    if (hasApiBaseUrl && !apiBaseUrl.startsWith(AppConstants.httpsScheme)) {
      throw const FormatException(AppConstants.configErrorInsecureApiBaseUrl);
    }
    if (environment.isProduction && !hasApiBaseUrl) {
      throw const FormatException(AppConstants.configErrorMissingApiBaseUrl);
    }
  }
}
