enum AppEnvironment {
  development('development'),
  staging('staging'),
  production('production');

  const AppEnvironment(this.value);

  final String value;

  bool get isProduction => this == AppEnvironment.production;

  static AppEnvironment fromValue(String value) {
    for (final AppEnvironment environment in AppEnvironment.values) {
      if (environment.value == value) {
        return environment;
      }
    }
    return AppEnvironment.development;
  }
}
