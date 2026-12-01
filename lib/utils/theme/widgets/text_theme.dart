import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';

class AppTextTheme {
  AppTextTheme._();

  static TextStyle _style(double size, FontWeight weight, Color color) =>
      TextStyle(
        fontFamily: 'Nunito',
        fontSize: size,
        fontWeight: weight,
        color: color,
      );

  static final lightTextTheme = TextTheme(
    headlineLarge: _style(32.0, FontWeight.bold, AppColors.textPrimary),
    headlineMedium: _style(24.0, FontWeight.w600, AppColors.textPrimary),
    headlineSmall: _style(18.0, FontWeight.w600, AppColors.textPrimary),
    titleLarge: _style(16.0, FontWeight.w600, AppColors.textPrimary),
    titleMedium: _style(16.0, FontWeight.w500, AppColors.textPrimary),
    titleSmall: _style(16.0, FontWeight.w400, AppColors.textPrimary),
    bodyLarge: _style(14.0, FontWeight.w500, AppColors.textPrimary),
    bodyMedium: _style(14.0, FontWeight.normal, AppColors.textPrimary),
    bodySmall:
        _style(14.0, FontWeight.w500, AppColors.tint(AppColors.textPrimary, 0.65)),
    labelLarge: _style(12.0, FontWeight.normal, AppColors.textPrimary),
    labelMedium:
        _style(12.0, FontWeight.normal, AppColors.tint(AppColors.textPrimary, 0.6)),
  );
}
