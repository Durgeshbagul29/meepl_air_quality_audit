import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

/// Pill badge displaying the user's role on the profile card.
class ProfileRoleBadge extends StatelessWidget {
  const ProfileRoleBadge({
    super.key,
    required this.role,
  });

  final String role;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.smMd,
        vertical: AppSizes.xs,
      ),
      decoration: BoxDecoration(
        color: palette.primaryLight,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Iconsax.shield_tick,
            size: AppSizes.fontSizeSm,
            color: palette.primaryDark,
          ),
          const SizedBox(width: AppSizes.xsSm),
          Text(
            role,
            style: AppTextStyles.caption.copyWith(
              color: palette.primaryDark,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
