import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';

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
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
        checkmarkColor: palette.primary,
      );
}
