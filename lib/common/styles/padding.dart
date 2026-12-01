import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class AppPadding {
  AppPadding._();

  static const EdgeInsetsGeometry screenPadding = EdgeInsets.all(
    AppSizes.defaultSpace,
  );

  static const EdgeInsetsGeometry screenNotTopPadding = EdgeInsets.only(
    left: AppSizes.defaultSpace,
    right: AppSizes.defaultSpace,
    bottom: AppSizes.defaultSpace,
  );

  static const EdgeInsetsGeometry cardPadding = EdgeInsets.all(AppSizes.md);
}
