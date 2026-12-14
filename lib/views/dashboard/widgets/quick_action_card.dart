import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Action shortcut card displayed in the dashboard Quick Actions grid.
class QuickActionCard extends StatelessWidget {
  const QuickActionCard({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.subtitle,
    this.color,
  });

  final String label;
  final String? subtitle;
  final IconData icon;
  final Color? color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final accent = color ?? palette.primary;

    return CommonCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSizes.borderRadiusXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: AppSizes.xxl,
                height: AppSizes.xxl,
                decoration: BoxDecoration(
                  color: AppColors.tint(accent, 0.12),
                  borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
                ),
                child: Icon(icon, color: accent, size: AppSizes.iconMdSm),
              ),
              Icon(
                Iconsax.arrow_right_3,
                size: AppSizes.iconSm,
                color: AppColors.textSecondary.withValues(alpha: 0.65),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.borderRadiusXl),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: AppSizes.fontSizeSm,
              fontWeight: FontWeight.w600,
              color: palette.textPrimary,
            ),
          ),
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const SizedBox(height: AppSizes.xxs),
            Text(
              subtitle!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: AppSizes.fontSizeXs,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
