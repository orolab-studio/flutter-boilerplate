import 'package:flutter_boilerplate/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

final class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final IconData? buttonIcon = icon;
    if (buttonIcon == null) {
      return FilledButton(onPressed: onPressed, child: Text(label));
    }
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(buttonIcon, size: AppSpacing.iconSize),
      label: Text(label),
    );
  }
}
