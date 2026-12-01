import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';

class AppShadowStyle {
  AppShadowStyle._();

  static final BoxShadow cardShadow = BoxShadow(
    color: AppColors.tint(AppColors.darkGrey, 0.1),
    blurRadius: 24,
    spreadRadius: 2,
    offset: const Offset(0, 2),
  );

  static final BoxShadow elevatedShadow = BoxShadow(
    color: AppColors.tint(AppColors.black, 0.08),
    blurRadius: 12,
    offset: const Offset(0, 4),
  );
}
