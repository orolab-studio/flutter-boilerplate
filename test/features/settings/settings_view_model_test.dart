import 'package:flutter_boilerplate/features/settings/domain/entities/app_settings.dart';
import 'package:flutter_boilerplate/features/settings/domain/usecases/get_app_settings.dart';
import 'package:flutter_boilerplate/features/settings/domain/usecases/update_app_settings.dart';
import 'package:flutter_boilerplate/features/settings/presentation/settings_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fakes.dart';

void main() {
  test('persists a theme change through the use case', () async {
    final FakeSettingsRepository repository = FakeSettingsRepository();
    final SettingsViewModel viewModel = SettingsViewModel(
      getAppSettings: GetAppSettings(repository),
      updateAppSettings: UpdateAppSettings(repository),
    );

    await viewModel.changeThemeModeOption(ThemeModeOption.dark);

    expect(viewModel.settings.themeModeOption, ThemeModeOption.dark);
    expect(repository.storedSettings.themeModeOption, ThemeModeOption.dark);
  });

  test('rolls back when saving fails', () async {
    final FakeSettingsRepository repository = FakeSettingsRepository()
      ..shouldFailOnSave = true;
    final SettingsViewModel viewModel = SettingsViewModel(
      getAppSettings: GetAppSettings(repository),
      updateAppSettings: UpdateAppSettings(repository),
    );

    await viewModel.changeLanguageOption(LanguageOption.vietnamese);

    expect(viewModel.settings.languageOption, LanguageOption.system);
  });
}
