import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';

class AppChipTheme {
  AppChipTheme._();

  static final lightChipTheme = ChipThemeData(
    disabledColor: AppColors.tint(AppColors.grey, 0.4),
    labelStyle: const TextStyle(
      fontFamily: 'Nunito',
      color: AppColors.textPrimary,
    ),
    selectedColor: AppColors.lightGreen,
    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
    checkmarkColor: AppColors.primary,
  );
}
