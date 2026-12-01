import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class AppOutlinedButtonTheme {
  AppOutlinedButtonTheme._();

  static OutlinedButtonThemeData build(
    AppThemePalette palette,
    String fontFamily,
  ) =>
      OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          elevation: 0,
          foregroundColor: palette.primary,
          minimumSize: const Size(64, 48),
          side: BorderSide(color: palette.primary),
          textStyle: TextStyle(
            fontFamily: fontFamily,
            fontSize: 15,
            color: palette.primary,
            fontWeight: FontWeight.w600,
          ),
          padding: const EdgeInsets.symmetric(
            vertical: AppSizes.buttonHeight,
            horizontal: 20,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.buttonRadius),
          ),
        ),
      );
}
