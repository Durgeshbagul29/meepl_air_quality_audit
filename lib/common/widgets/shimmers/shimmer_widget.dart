import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Shimmer placeholder block(s) shown while content loads.
class ShimmerWidget extends StatelessWidget {
  const ShimmerWidget({super.key, this.height = AppSizes.shimmerHeight, this.count = 3});
  final double height;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.border,
      highlightColor: Colors.white,
      child: Column(
        children: List.generate(
          count,
          (i) => Container(
            height: height,
            margin: const EdgeInsets.only(bottom: AppSizes.smMd),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSizes.cardRadiusLg),
            ),
          ),
        ),
      ),
    );
  }
}
