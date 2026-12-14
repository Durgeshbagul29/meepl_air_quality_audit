import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class AppShadowStyle {
  AppShadowStyle._();

  static final BoxShadow cardShadow = BoxShadow(
    color: AppColors.tint(AppColors.darkGrey, 0.1),
    blurRadius: AppSizes.lg,
    spreadRadius: AppSizes.xxs,
    offset: const Offset(0, AppSizes.xxs),
  );

  static final BoxShadow elevatedShadow = BoxShadow(
    color: AppColors.tint(AppColors.black, 0.08),
    blurRadius: AppSizes.smMd,
    offset: const Offset(0, AppSizes.xs),
  );
}
