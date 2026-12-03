import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class AppTextFieldTheme {
  AppTextFieldTheme._();

  static OutlineInputBorder _border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSizes.inputFieldRadius),
        borderSide: BorderSide(color: color, width: width),
      );

  static InputDecorationTheme build(
    AppThemePalette palette,
    String fontFamily,
  ) =>
      InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        hoverColor: Colors.transparent,
        isDense: true,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        errorMaxLines: 3,
        prefixIconColor: AppColors.textSecondary,
        suffixIconColor: AppColors.textSecondary,
        labelStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 13,
          color: AppColors.textSecondary,
        ),
        hintStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: AppSizes.fontSizeSm,
          color: AppColors.textSecondary,
        ),
        floatingLabelStyle: TextStyle(
          fontFamily: fontFamily,
          color: AppColors.tint(palette.textPrimary, 0.85),
        ),
        border: _border(AppColors.border),
        enabledBorder: _border(AppColors.border),
        focusedBorder: _border(palette.primary, 1.6),
        errorBorder: _border(AppColors.error),
        focusedErrorBorder: _border(AppColors.error, 1.6),
      );
}
