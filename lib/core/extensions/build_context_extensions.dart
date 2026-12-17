import 'package:flutter_boilerplate/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

extension BuildContextExtensions on BuildContext {
  AppLocalizations get localizations => AppLocalizations.of(this);

  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;
}
