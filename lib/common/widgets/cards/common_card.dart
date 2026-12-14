import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class CommonCard extends StatelessWidget {
  const CommonCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSizes.md),
    this.onTap,
    this.margin,
    this.color,
    this.borderColor,
    this.borderWidth = AppSizes.borderWidth,
    this.showBorder = true,
    this.boxShadow,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final Color? borderColor;
  final double borderWidth;
  final bool showBorder;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSizes.cardRadiusLg);
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: color ?? AppColors.card,
        borderRadius: radius,
        border: showBorder ? Border.all(color: borderColor ?? AppColors.border, width: borderWidth) : null,
        boxShadow: boxShadow ??
            [BoxShadow(color: AppColors.tint(AppColors.of(context).primaryDark, 0.06), blurRadius: AppSizes.smMd, offset: const Offset(0, AppSizes.xs))],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
