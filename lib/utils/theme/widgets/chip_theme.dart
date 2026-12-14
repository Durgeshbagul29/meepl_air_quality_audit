import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class AppChipTheme {
  AppChipTheme._();

  static ChipThemeData build(AppThemePalette palette, String fontFamily) =>
      ChipThemeData(
        disabledColor: AppColors.tint(AppColors.grey, 0.4),
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          color: palette.textPrimary,
        ),
        selectedColor: palette.primaryLight,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.smMd,
          vertical: AppSizes.cardRadiusSm,
        ),
        checkmarkColor: palette.primary,
      );
}
