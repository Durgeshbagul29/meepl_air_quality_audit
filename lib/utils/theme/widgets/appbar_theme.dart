import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/common/widgets/system_ui/app_system_ui_overlay.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class AppAppBarTheme {
  AppAppBarTheme._();

  static AppBarTheme build(AppThemePalette palette, String fontFamily) =>
      AppBarTheme(
        elevation: 0,
        centerTitle: false,
        scrolledUnderElevation: 0,
        backgroundColor: palette.primary,
        foregroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        iconTheme:
            const IconThemeData(color: AppColors.white, size: AppSizes.iconMd),
        actionsIconTheme:
            const IconThemeData(color: AppColors.white, size: AppSizes.iconMd),
        titleTextStyle: TextStyle(
          fontFamily: fontFamily,
          fontSize: 17.0,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
        systemOverlayStyle: AppSystemUiOverlay.getOverlayStyle(
          statusBarIconBrightness: Brightness.light,
        ),
      );
}
