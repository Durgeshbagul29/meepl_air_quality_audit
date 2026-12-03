import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

class ProfileLogoutTile extends StatelessWidget {
  const ProfileLogoutTile({
    super.key,
    required this.onTap,
  });

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return CommonCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: AppColors.tint(AppColors.error, 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Iconsax.logout, size: 20, color: AppColors.error),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Logout',
                  style: AppTextStyles.bodyBold.copyWith(color: AppColors.error),
                ),
                const SizedBox(height: 2),
                Text('Sign out from your account', style: AppTextStyles.caption),
              ],
            ),
          ),
          const Icon(
            Iconsax.arrow_right_3,
            size: 18,
            color: AppColors.error,
          ),
        ],
      ),
    );
  }
}
