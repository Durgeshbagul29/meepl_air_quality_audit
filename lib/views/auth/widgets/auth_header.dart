import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/images.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Corporate branding header for the MEEPL Login screen.
class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final palette = AppColors.of(context);

    return Column(
      children: [
        Container(
          width: AppSizes.imgMd + AppSizes.md,
          height: AppSizes.imgMd + AppSizes.md,
          padding: const EdgeInsets.all(AppSizes.sm),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusXXl),
            // border: Border.all(
            //   color: AppColors.tint(palette.primary, 0.18),
            //   width: 1.5,
            // ),
            // boxShadow: [
            //   BoxShadow(
            //     color: AppColors.tint(palette.primaryDark, 0.08),
            //     blurRadius: AppSizes.md,
            //     offset: const Offset(0, AppSizes.xs),
            //   ),
            // ],
          ),
          child: SvgPicture.asset(
            AppImages.meeplLogo,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: AppSizes.md),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.md,
            vertical: AppSizes.xs,
          ),
          decoration: BoxDecoration(
            color: palette.primaryLight,
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusXXl),
            border: Border.all(color: AppColors.tint(palette.primary, 0.2)),
          ),
          child: Text(
            AppText.authBadge,
            style: textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: palette.primaryDark,
              letterSpacing: 0.7,
            ),
          ),
        ),
        const SizedBox(height: AppSizes.sm),
        Text(
          AppText.authCompanyName,
          textAlign: TextAlign.center,
          style: textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: palette.textPrimary,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        Text(
          AppText.loginTitle,
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: AppSizes.xs),
        Text(
          AppText.loginSubTitle,
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(
            color: AppColors.textSecondary,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
