import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/theme/widgets/appbar_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/bottom_sheet_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/checkbox_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/chip_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/elevated_button_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/outlined_button_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/text_field_theme.dart';
import 'package:meepl_air_quality_audit/utils/theme/widgets/text_theme.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';

/// Light-only Material 3 theme using bundled Nunito font and modular theme parts.
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      secondary: AppColors.secondary,
      error: AppColors.error,
      surface: AppColors.card,
      onSurface: AppColors.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Nunito',
      brightness: Brightness.light,
      colorScheme: scheme,
      primaryColor: AppColors.primary,
      disabledColor: AppColors.grey,
      scaffoldBackgroundColor: AppColors.background,
      textTheme: AppTextTheme.lightTextTheme,
      appBarTheme: AppAppBarTheme.lightAppBarTheme,
      chipTheme: AppChipTheme.lightChipTheme,
      checkboxTheme: AppCheckBoxTheme.lightCheckboxTheme,
      bottomSheetTheme: AppBottomSheetTheme.lightBottomSheetTheme,
      inputDecorationTheme: AppTextFieldTheme.lightInputDecorationTheme,
      elevatedButtonTheme: AppElevatedButtonTheme.lightElevatedButtonTheme,
      outlinedButtonTheme: AppOutlinedButtonTheme.lightOutlinedButtonTheme,
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: AppColors.white,
        indicatorColor: AppColors.lightGreen,
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
      dividerColor: AppColors.border,
    );
  }
}
