import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Gradient banner with overlapping circular initials avatar for the profile card.
class ProfileAvatarBanner extends StatelessWidget {
  const ProfileAvatarBanner({
    super.key,
    required this.initials,
  });

  final String initials;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Stack(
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
                initials,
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
    );
  }
}
