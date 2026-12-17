import 'package:flutter_boilerplate/core/theme/app_colors.dart';
import 'package:flutter_boilerplate/core/theme/app_radius.dart';
import 'package:flutter_boilerplate/core/theme/app_spacing.dart';
import 'package:flutter_boilerplate/core/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static ThemeData light() => _buildTheme(Brightness.light);

  static ThemeData dark() => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.medium),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(AppSpacing.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.medium),
          ),
        ),
      ),
      textTheme: const TextTheme(
        displaySmall: TextStyle(
          fontSize: AppTypography.displayFontSize,
          fontWeight: FontWeight.w700,
        ),
        titleLarge: TextStyle(
          fontSize: AppTypography.titleFontSize,
          fontWeight: FontWeight.w700,
        ),
        headlineSmall: TextStyle(
          fontSize: AppTypography.headlineFontSize,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(fontSize: AppTypography.bodyFontSize),
        bodyMedium: TextStyle(fontSize: AppTypography.labelFontSize),
        labelLarge: TextStyle(
          fontSize: AppTypography.labelFontSize,
          fontWeight: FontWeight.w600,
        ),
        bodySmall: TextStyle(fontSize: AppTypography.captionFontSize),
      ),
    );
  }
}
