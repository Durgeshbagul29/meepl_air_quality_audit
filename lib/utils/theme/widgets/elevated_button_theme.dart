import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class AppElevatedButtonTheme {
  AppElevatedButtonTheme._();

  static ElevatedButtonThemeData build(
    AppThemePalette palette,
    String fontFamily,
  ) =>
      ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          foregroundColor: AppColors.white,
          backgroundColor: palette.primary,
          disabledForegroundColor: AppColors.darkGrey,
          disabledBackgroundColor: AppColors.buttonDisabled,
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(
            vertical: AppSizes.buttonHeight,
            horizontal: AppSizes.md,
          ),
          textStyle: TextStyle(
            fontFamily: fontFamily,
            fontSize: 15,
            color: AppColors.textWhite,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
          ),
        ),
      );
}
