import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/models/user_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

class ProfileInfoCard extends StatelessWidget {
  const ProfileInfoCard({
    super.key,
    required this.user,
  });

  final UserModel user;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return CommonCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                height: AppSizes.imgMd,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: palette.linearGradient,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppSizes.borderRadiusXl),
                  ),
                ),
              ),
              Positioned(
                bottom: -(AppSizes.iconButtonBox + AppSizes.xxs),
                child: Container(
                  padding: const EdgeInsets.all(AppSizes.xs),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.tint(palette.primaryDark, 0.16),
                        blurRadius: AppSizes.smMd,
                        offset: const Offset(0, AppSizes.xs),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    radius: AppSizes.iconButtonBox,
                    backgroundColor: palette.primaryLight,
                    child: Text(
                      user.initials,
                      style: TextStyle(
                        fontSize: AppSizes.fontSizeXXl,
                        color: palette.primaryDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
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
                Container(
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
                        user.role,
                        style: AppTextStyles.caption.copyWith(
                          color: palette.primaryDark,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSizes.mdLg),
                const Divider(height: AppSizes.borderWidth),
                const SizedBox(height: AppSizes.smMd),
                _ProfileInfoRow(
                  icon: Iconsax.personalcard,
                  label: 'Employee ID',
                  value: user.employeeId,
                ),
                _ProfileInfoRow(
                  icon: Iconsax.sms,
                  label: 'Email',
                  value: user.email,
                ),
                const _ProfileInfoRow(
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

class _ProfileInfoRow extends StatelessWidget {
  const _ProfileInfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.xsSm),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSizes.sm),
            decoration: BoxDecoration(
              color: AppColors.tint(palette.primary, 0.08),
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
            ),
            child: Icon(icon, size: AppSizes.iconSm, color: palette.primary),
          ),
          const SizedBox(width: AppSizes.cardRadiusSm),
          Text(label, style: AppTextStyles.caption),
          const SizedBox(width: AppSizes.smMd),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.bodyBold.copyWith(fontSize: AppSizes.fontSizeSm),
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
