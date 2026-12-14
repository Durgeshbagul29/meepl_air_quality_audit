import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/enums.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class AppTextStyles {
  AppTextStyles._();

  /// Active font family updated by `ThemeController`. Defaults to PT Sans.
  static String activeFontFamily = AppFontOption.ptSans.fontFamily;

  static TextStyle _base(double size, FontWeight w, Color c) => TextStyle(
        fontFamily: activeFontFamily,
        fontSize: size,
        fontWeight: w,
        color: c,
      );

  static TextStyle get h1 =>
      _base(AppSizes.fontSizeXXl, FontWeight.w700, AppColors.textPrimary);
  static TextStyle get h2 =>
      _base(AppSizes.fontSizeLg, FontWeight.w700, AppColors.textPrimary);
  static TextStyle get h3 =>
      _base(AppSizes.fontSizeSmMd, FontWeight.w600, AppColors.textPrimary);
  static TextStyle get body =>
      _base(AppSizes.fontSizeSm, FontWeight.w400, AppColors.textPrimary);
  static TextStyle get bodyBold =>
      _base(AppSizes.fontSizeSm, FontWeight.w600, AppColors.textPrimary);
  static TextStyle get caption =>
      _base(AppSizes.fontSizeXs, FontWeight.w400, AppColors.textSecondary);
  static TextStyle get captionBold =>
      _base(AppSizes.fontSizeXs, FontWeight.w600, AppColors.textSecondary);
  static TextStyle get button =>
      _base(AppSizes.fontSizeSm, FontWeight.w600, Colors.white);
}
