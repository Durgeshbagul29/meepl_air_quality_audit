import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Compact KPI metric card displayed in the dashboard Overview grid.
class StatisticsCard extends StatelessWidget {
  const StatisticsCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    this.onTap,
  });

  final String label;
  final int value;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return CommonCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSizes.borderRadiusXl),
      showBorder: false,
      boxShadow: [
        BoxShadow(
          color: AppColors.tint(palette.primaryDark, 0.08),
          blurRadius: AppSizes.sm,
          offset: const Offset(0, AppSizes.xxs),
        ),
      ],
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: AppSizes.imgSm - AppSizes.xs,
            height: AppSizes.imgSm - AppSizes.xs,
            decoration: BoxDecoration(
              color: AppColors.tint(color, 0.12),
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
            ),
            child: Icon(icon, color: color, size: AppSizes.iconBack),
          ),
          const SizedBox(width: AppSizes.smMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$value',
                  style: TextStyle(
                    fontSize: AppSizes.fontSizeXXl,
                    fontWeight: FontWeight.w700,
                    height: 1.1,
                    letterSpacing: -0.4,
                    color: palette.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSizes.xxs),
                Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: AppSizes.fontSizeXs,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
