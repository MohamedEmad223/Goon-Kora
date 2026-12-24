import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_fonts.dart';
import 'app_styles.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light => _build(
        const ColorScheme.light(
          primary: AppColors.primaryLight,
          onPrimary: AppColors.onPrimaryLight,
          secondary: AppColors.secondaryLight,
          onSecondary: AppColors.onSecondaryLight,
          surface: AppColors.surfaceLight,
          onSurface: AppColors.textPrimaryLight,
          onSurfaceVariant: AppColors.textSecondaryLight,
          outline: AppColors.borderLight,
          error: AppColors.errorLight,
          onError: AppColors.onErrorLight,
        ),
        AppColors.backgroundLight,
      );

  static ThemeData get dark => _build(
        const ColorScheme.dark(
          primary: AppColors.primaryDark,
          onPrimary: AppColors.onPrimaryDark,
          secondary: AppColors.secondaryDark,
          onSecondary: AppColors.onSecondaryDark,
          surface: AppColors.surfaceDark,
          onSurface: AppColors.textPrimaryDark,
          onSurfaceVariant: AppColors.textSecondaryDark,
          outline: AppColors.borderDark,
          error: AppColors.errorDark,
          onError: AppColors.onErrorDark,
        ),
        AppColors.backgroundDark,
      );

  static ThemeData _build(ColorScheme colors, Color background) {
    return ThemeData(
      fontFamily: AppFonts.body,
      colorScheme: colors,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: colors.onSurface,
        elevation: 0,
        centerTitle: true,
      ),
      textTheme: TextTheme(
        headlineSmall: AppStyles.bold24,
        titleLarge: AppStyles.semiBold20,
        titleMedium: AppStyles.semiBold16,
        bodyLarge: AppStyles.regular16,
        bodyMedium: AppStyles.regular14,
        bodySmall: AppStyles.regular12,
      ),
    );
  }
}
