import 'package:flutter_boilerplate/core/constants/route_names.dart';
import 'package:flutter_boilerplate/core/extensions/build_context_extensions.dart';
import 'package:flutter_boilerplate/core/widgets/empty_state_view.dart';
import 'package:flutter_boilerplate/features/home/presentation/home_screen.dart';
import 'package:flutter_boilerplate/features/settings/presentation/settings_screen.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (BuildContext context) => const HomeScreen(),
        );
      case RouteNames.settings:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (BuildContext context) => const SettingsScreen(),
        );
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (BuildContext context) => Scaffold(
            body: EmptyStateView(
              title: context.localizations.routeNotFoundTitle,
              description: context.localizations.routeNotFoundDescription,
            ),
          ),
        );
    }
  }
}
