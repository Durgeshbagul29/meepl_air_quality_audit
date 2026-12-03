import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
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
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: AppColors.tint(palette.primary, 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Iconsax.setting_2, size: 20, color: palette.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Settings & About', style: AppTextStyles.bodyBold),
                const SizedBox(height: 2),
                Text(
                  'Theme, font family & app info',
                  style: AppTextStyles.caption,
                ),
              ],
            ),
          ),
          Icon(
            Iconsax.arrow_right_3,
            size: 18,
            color: AppColors.textSecondary,
          ),
        ],
      ),
    );
  }
}
