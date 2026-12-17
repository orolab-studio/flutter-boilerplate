abstract final class AppConstants {
  static const String defaultAppName = 'Flutter Boilerplate';
  static const int defaultApiTimeoutSeconds = 30;
  static const String httpsScheme = 'https://';
  static const String configErrorTitle = 'Configuration error';
  static const String configErrorEmptyAppName = 'APP_NAME must not be empty.';
  static const String configErrorInvalidTimeout =
      'API_TIMEOUT_SECONDS must be greater than zero.';
  static const String configErrorInsecureApiBaseUrl =
      'API_BASE_URL must start with https://.';
  static const String configErrorMissingApiBaseUrl =
      'API_BASE_URL is required in production.';
  static const String unknownRouteName = 'unknown';
  static const int singleLineMaxLines = 1;
  static const int descriptionMaxLines = 3;
}
