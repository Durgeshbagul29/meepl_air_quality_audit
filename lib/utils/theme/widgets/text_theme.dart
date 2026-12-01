import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';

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
        headlineLarge:
            _style(fontFamily, 32.0, FontWeight.bold, palette.textPrimary),
        headlineMedium:
            _style(fontFamily, 24.0, FontWeight.w600, palette.textPrimary),
        headlineSmall:
            _style(fontFamily, 18.0, FontWeight.w600, palette.textPrimary),
        titleLarge:
            _style(fontFamily, 16.0, FontWeight.w600, palette.textPrimary),
        titleMedium:
            _style(fontFamily, 16.0, FontWeight.w500, palette.textPrimary),
        titleSmall:
            _style(fontFamily, 16.0, FontWeight.w400, palette.textPrimary),
        bodyLarge:
            _style(fontFamily, 14.0, FontWeight.w500, palette.textPrimary),
        bodyMedium:
            _style(fontFamily, 14.0, FontWeight.normal, palette.textPrimary),
        bodySmall: _style(
          fontFamily,
          14.0,
          FontWeight.w500,
          AppColors.tint(palette.textPrimary, 0.65),
        ),
        labelLarge:
            _style(fontFamily, 12.0, FontWeight.normal, palette.textPrimary),
        labelMedium: _style(
          fontFamily,
          12.0,
          FontWeight.normal,
          AppColors.tint(palette.textPrimary, 0.6),
        ),
      );
}
