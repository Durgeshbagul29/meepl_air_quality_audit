import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class AppTextTheme {
  AppTextTheme._();

  static TextStyle _style(
    String fontFamily,
    double size,
    FontWeight weight,
    Color color,
  ) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: size,
        fontWeight: weight,
        color: color,
      );

  static TextTheme build(AppThemePalette palette, String fontFamily) =>
      TextTheme(
        headlineLarge: _style(
          fontFamily,
          AppSizes.fontSizeDisplay,
          FontWeight.bold,
          palette.textPrimary,
        ),
        headlineMedium: _style(
          fontFamily,
          AppSizes.fontSizeXXl,
          FontWeight.w600,
          palette.textPrimary,
        ),
        headlineSmall: _style(
          fontFamily,
          AppSizes.fontSizeLg,
          FontWeight.w600,
          palette.textPrimary,
        ),
        titleLarge: _style(
          fontFamily,
          AppSizes.fontSizeMd,
          FontWeight.w600,
          palette.textPrimary,
        ),
        titleMedium: _style(
          fontFamily,
          AppSizes.fontSizeMd,
          FontWeight.w500,
          palette.textPrimary,
        ),
        titleSmall: _style(
          fontFamily,
          AppSizes.fontSizeMd,
          FontWeight.w400,
          palette.textPrimary,
        ),
        bodyLarge: _style(
          fontFamily,
          AppSizes.fontSizeSm,
          FontWeight.w500,
          palette.textPrimary,
        ),
        bodyMedium: _style(
          fontFamily,
          AppSizes.fontSizeSm,
          FontWeight.normal,
          palette.textPrimary,
        ),
        bodySmall: _style(
          fontFamily,
          AppSizes.fontSizeSm,
          FontWeight.w500,
          AppColors.tint(palette.textPrimary, 0.65),
        ),
        labelLarge: _style(
          fontFamily,
          AppSizes.fontSizeXs,
          FontWeight.normal,
          palette.textPrimary,
        ),
        labelMedium: _style(
          fontFamily,
          AppSizes.fontSizeXs,
          FontWeight.normal,
          AppColors.tint(palette.textPrimary, 0.6),
        ),
      );
}
