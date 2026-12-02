import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/images.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

/// Corporate branding header for the MEEPL Login screen.
class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    const green = AppColors.greenPalette;

    return Column(
      children: [
        Container(
          width: 84,
          height: 84,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: AppColors.tint(green.primary, 0.18),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.tint(green.primaryDark, 0.08),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: SvgPicture.asset(
            AppImages.meeplLogo,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: AppSizes.md),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: green.primaryLight,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.tint(green.primary, 0.2)),
          ),
          child: Text(
            'MEEPL • AIR QUALITY AUDIT',
            style: TextStyle(
              fontFamily: AppTextStyles.activeFontFamily,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: green.primaryDark,
              letterSpacing: 0.7,
            ),
          ),
        ),
        const SizedBox(height: AppSizes.sm),
        Text(
          'MAHABAL ENVIRO ENGINEERS PVT. LTD.',
          textAlign: TextAlign.center,
          style: AppTextStyles.captionBold.copyWith(
            color: green.textPrimary,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: AppSizes.lg),
        Text(
          'Welcome Back',
          textAlign: TextAlign.center,
          style: AppTextStyles.h1.copyWith(
            fontSize: 26,
            color: green.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Sign in to continue to your Air Quality Audit workspace.',
          textAlign: TextAlign.center,
          style: AppTextStyles.body.copyWith(
            color: AppColors.textSecondary,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
