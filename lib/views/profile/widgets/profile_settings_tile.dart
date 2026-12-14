import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

class ProfileSettingsTile extends StatelessWidget {
  const ProfileSettingsTile({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return CommonCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSizes.sm),
            decoration: BoxDecoration(
              color: AppColors.tint(palette.primary, 0.1),
              borderRadius: BorderRadius.circular(AppSizes.cardRadiusSm),
            ),
            child: Icon(
              Iconsax.setting_2,
              size: AppSizes.iconMdSm,
              color: palette.primary,
            ),
          ),
          const SizedBox(width: AppSizes.smMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Settings & About', style: AppTextStyles.bodyBold),
                const SizedBox(height: AppSizes.xxs),
                Text(
                  'Theme, font family & app info',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          const Icon(
            Iconsax.arrow_right_3,
            size: AppSizes.iconSmMd,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
