import 'package:flutter_boilerplate/app/app.dart';
import 'package:flutter_boilerplate/app/app_providers.dart';
import 'package:flutter_boilerplate/core/config/app_config.dart';
import 'package:flutter_boilerplate/core/config/app_environment.dart';
import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('renders the home screen with the app name', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    const AppConfig config = AppConfig(
      environment: AppEnvironment.development,
      appName: 'Boilerplate Dev',
      apiBaseUrl: 'https://api.dev.example.com',
      apiTimeout: Duration(seconds: 30),
      isLoggingEnabled: false,
    );

    await tester.pumpWidget(
      MultiProvider(
        providers: AppProviders.build(
          config: config,
          sharedPreferences: sharedPreferences,
          initialSettings: const AppSettings(
            languageOption: LanguageOption.english,
          ),
        ),
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Boilerplate Dev'), findsOneWidget);
    expect(find.text('Build the next app faster'), findsOneWidget);
    expect(find.text('You have opened this app 1 times.'), findsOneWidget);
  });
}
