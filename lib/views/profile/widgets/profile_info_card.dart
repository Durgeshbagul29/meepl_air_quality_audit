import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/models/user_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/views/profile/widgets/profile_avatar_banner.dart';
import 'package:meepl_air_quality_audit/views/profile/widgets/profile_info_row.dart';
import 'package:meepl_air_quality_audit/views/profile/widgets/profile_role_badge.dart';

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({
    super.key,
    required this.user,
  });

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    return CommonCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ProfileAvatarBanner(initials: user.initials),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.md,
              AppSizes.imgSm,
              AppSizes.md,
              AppSizes.md,
            ),
            child: Column(
              children: [
                Text(
                  user.name,
                  style: AppTextStyles.h2,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSizes.xsSm),
                ProfileRoleBadge(role: user.role),
                const SizedBox(height: AppSizes.mdLg),
                const Divider(height: AppSizes.borderWidth),
                const SizedBox(height: AppSizes.smMd),
                ProfileInfoRow(
                  icon: Iconsax.personalcard,
                  label: 'Employee ID',
                  value: user.employeeId,
                ),
                ProfileInfoRow(
                  icon: Iconsax.sms,
                  label: 'Email',
                  value: user.email,
                ),
                const ProfileInfoRow(
                  icon: Iconsax.building,
                  label: 'Organisation',
                  value: 'MEEPL (demo profile)',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
