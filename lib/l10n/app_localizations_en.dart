// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homeWelcomeTitle => 'Build the next app faster';

  @override
  String get homeWelcomeDescription =>
      'Clean Architecture, MVVM and Provider, with strict format, lint and no magic values.';

  @override
  String homeVisitCount(int visitCount) {
    return 'You have opened this app $visitCount times.';
  }

  @override
  String get homeVisitCountEmpty => 'Visit count is loading.';

  @override
  String get homeErrorTitle => 'Could not load home';

  @override
  String get homeErrorDescription =>
      'Something went wrong while reading local data.';

  @override
  String get retry => 'Try again';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsThemeTitle => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsLanguageTitle => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageVietnamese => 'Vietnamese';

  @override
  String get routeNotFoundTitle => 'Page not found';

  @override
  String get routeNotFoundDescription => 'The requested route does not exist.';
}
