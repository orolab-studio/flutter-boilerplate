import 'package:flutter_boilerplate/core/constants/app_constants.dart';
import 'package:flutter_boilerplate/core/extensions/build_context_extensions.dart';
import 'package:flutter_boilerplate/core/theme/app_spacing.dart';
import 'package:flutter_boilerplate/core/widgets/primary_button.dart';
import 'package:material_ui/material_ui.dart';

final class ErrorStateView extends StatelessWidget {
  const ErrorStateView({
    required this.title,
    required this.description,
    required this.retryLabel,
    required this.onRetryPressed,
    super.key,
  });

  final String title;
  final String description;
  final String retryLabel;
  final VoidCallback onRetryPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.error_outline,
              size: AppSpacing.extraLarge,
              color: context.colorScheme.error,
            ),
            const SizedBox(height: AppSpacing.medium),
            Text(
              title,
              style: context.textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              description,
              style: context.textTheme.bodyMedium,
              textAlign: TextAlign.center,
              maxLines: AppConstants.descriptionMaxLines,
            ),
            const SizedBox(height: AppSpacing.large),
            PrimaryButton(label: retryLabel, onPressed: onRetryPressed),
          ],
        ),
      ),
    );
  }
}
