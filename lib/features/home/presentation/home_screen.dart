import 'package:flutter_boilerplate/core/config/app_config.dart';
import 'package:flutter_boilerplate/core/constants/route_names.dart';
import 'package:flutter_boilerplate/core/extensions/build_context_extensions.dart';
import 'package:flutter_boilerplate/core/theme/app_spacing.dart';
import 'package:flutter_boilerplate/core/widgets/app_loading_indicator.dart';
import 'package:flutter_boilerplate/core/widgets/error_state_view.dart';
import 'package:flutter_boilerplate/features/home/domain/entities/home_summary.dart';
import 'package:flutter_boilerplate/features/home/presentation/home_view_model.dart';
import 'package:flutter_boilerplate/features/home/presentation/widgets/environment_badge.dart';
import 'package:flutter_boilerplate/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

final class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

final class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().loadHomeSummary();
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = context.localizations;
    final AppConfig config = context.watch<AppConfig>();
    final HomeViewModel viewModel = context.watch<HomeViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: Text(config.appName),
        actions: <Widget>[
          IconButton(
            tooltip: localizations.settingsTitle,
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.of(context).pushNamed(RouteNames.settings);
            },
          ),
        ],
      ),
      body: _buildBody(context, viewModel),
    );
  }

  Widget _buildBody(BuildContext context, HomeViewModel viewModel) {
    final AppLocalizations localizations = context.localizations;
    if (viewModel.isLoading) {
      return const AppLoadingIndicator();
    }
    if (viewModel.hasError) {
      return ErrorStateView(
        title: localizations.homeErrorTitle,
        description: localizations.homeErrorDescription,
        retryLabel: localizations.retry,
        onRetryPressed: viewModel.loadHomeSummary,
      );
    }
    final HomeSummary? summary = viewModel.summary;
    final AppConfig config = context.read<AppConfig>();
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      children: <Widget>[
        EnvironmentBadge(environmentLabel: config.environment.label),
        const SizedBox(height: AppSpacing.large),
        Text(
          localizations.homeWelcomeTitle,
          style: context.textTheme.displaySmall,
        ),
        const SizedBox(height: AppSpacing.small),
        Text(
          localizations.homeWelcomeDescription,
          style: context.textTheme.bodyLarge,
        ),
        const SizedBox(height: AppSpacing.large),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: Text(
              summary == null
                  ? localizations.homeVisitCountEmpty
                  : localizations.homeVisitCount(summary.visitCount),
              style: context.textTheme.bodyLarge,
            ),
          ),
        ),
      ],
    );
  }
}
