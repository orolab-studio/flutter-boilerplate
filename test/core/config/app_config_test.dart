import 'package:flutter_boilerplate/core/config/app_config.dart';
import 'package:flutter_boilerplate/core/config/app_environment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppConfig.validate', () {
    test('accepts a production config with an https api url', () {
      const AppConfig config = AppConfig(
        environment: AppEnvironment.production,
        appName: 'Boilerplate',
        apiBaseUrl: 'https://api.example.com',
        apiTimeout: Duration(seconds: 30),
        isLoggingEnabled: false,
      );

      expect(config.validate, returnsNormally);
    });

    test('rejects production without an api url', () {
      const AppConfig config = AppConfig(
        environment: AppEnvironment.production,
        appName: 'Boilerplate',
        apiBaseUrl: '',
        apiTimeout: Duration(seconds: 30),
        isLoggingEnabled: false,
      );

      expect(config.validate, throwsFormatException);
    });

    test('rejects a non-https api url', () {
      const AppConfig config = AppConfig(
        environment: AppEnvironment.development,
        appName: 'Boilerplate Dev',
        apiBaseUrl: 'http://api.example.com',
        apiTimeout: Duration(seconds: 30),
        isLoggingEnabled: true,
      );

      expect(config.validate, throwsFormatException);
    });
  });

  group('AppEnvironment.fromValue', () {
    test('parses known values and falls back to development', () {
      expect(AppEnvironment.fromValue('staging'), AppEnvironment.staging);
      expect(
        AppEnvironment.fromValue('unknown-value'),
        AppEnvironment.development,
      );
    });
  });
}
