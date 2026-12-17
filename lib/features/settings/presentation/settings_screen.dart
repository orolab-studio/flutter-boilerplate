import 'package:flutter_boilerplate/core/extensions/build_context_extensions.dart';
import 'package:flutter_boilerplate/core/theme/app_spacing.dart';
import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';
import 'package:flutter_boilerplate/features/settings/presentation/settings_view_model.dart';
import 'package:flutter_boilerplate/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

final class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = context.localizations;
    final SettingsViewModel viewModel = context.watch<SettingsViewModel>();
    return Scaffold(
      appBar: AppBar(title: Text(localizations.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: <Widget>[
          Text(
            localizations.settingsThemeTitle,
            style: context.textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.small),
          SegmentedButton<ThemeModeOption>(
            segments: <ButtonSegment<ThemeModeOption>>[
              ButtonSegment<ThemeModeOption>(
                value: ThemeModeOption.system,
                label: Text(localizations.themeSystem),
              ),
              ButtonSegment<ThemeModeOption>(
                value: ThemeModeOption.light,
                label: Text(localizations.themeLight),
              ),
              ButtonSegment<ThemeModeOption>(
                value: ThemeModeOption.dark,
                label: Text(localizations.themeDark),
              ),
            ],
            selected: <ThemeModeOption>{viewModel.settings.themeModeOption},
            onSelectionChanged: (Set<ThemeModeOption> selectedOptions) {
              viewModel.changeThemeModeOption(selectedOptions.first);
            },
          ),
          const SizedBox(height: AppSpacing.large),
          Text(
            localizations.settingsLanguageTitle,
            style: context.textTheme.headlineSmall,
          ),
          const SizedBox(height: AppSpacing.small),
          SegmentedButton<LanguageOption>(
            segments: <ButtonSegment<LanguageOption>>[
              ButtonSegment<LanguageOption>(
                value: LanguageOption.system,
                label: Text(localizations.languageSystem),
              ),
              ButtonSegment<LanguageOption>(
                value: LanguageOption.english,
                label: Text(localizations.languageEnglish),
              ),
              ButtonSegment<LanguageOption>(
                value: LanguageOption.vietnamese,
                label: Text(localizations.languageVietnamese),
              ),
            ],
            selected: <LanguageOption>{viewModel.settings.languageOption},
            onSelectionChanged: (Set<LanguageOption> selectedOptions) {
              viewModel.changeLanguageOption(selectedOptions.first);
            },
          ),
        ],
      ),
    );
  }
}
