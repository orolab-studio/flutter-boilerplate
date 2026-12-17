import 'package:flutter_boilerplate/core/config/app_environment.dart';
import 'package:flutter_boilerplate/core/extensions/build_context_extensions.dart';
import 'package:flutter_boilerplate/core/theme/app_radius.dart';
import 'package:flutter_boilerplate/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

final class EnvironmentBadge extends StatelessWidget {
  const EnvironmentBadge({required this.environmentLabel, super.key});

  final String environmentLabel;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
          vertical: AppSpacing.small,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.bolt_outlined,
              size: AppSpacing.badgeIconSize,
              color: context.colorScheme.onPrimaryContainer,
            ),
            const SizedBox(width: AppSpacing.small),
            Text(
              environmentLabel,
              style: context.textTheme.labelLarge?.copyWith(
                color: context.colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension AppEnvironmentLabel on AppEnvironment {
  String get label => value;
}
