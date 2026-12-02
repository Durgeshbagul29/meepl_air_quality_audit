import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/images.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({
    super.key,
    required this.title,
    required this.subTitle,
    required this.badgeLabel,
    this.icon,
    this.secondaryIcon,
    this.useLogo = false,
  });

  final String title;
  final String subTitle;
  final String badgeLabel;
  final IconData? icon;
  final IconData? secondaryIcon;
  final bool useLogo;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final graphicSize = (constraints.maxWidth * 0.56).clamp(150.0, 230.0);
        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: AppSizes.md),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight - 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: graphicSize,
                  height: graphicSize,
                  decoration: BoxDecoration(
                    color: palette.primaryLight,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.tint(palette.primary, 0.22),
                      width: 2,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (useLogo)
                        Padding(
                          padding: const EdgeInsets.all(28),
                          child: SvgPicture.asset(AppImages.meeplLogo),
                        )
                      else
                        Icon(
                          icon ?? Iconsax.wind_2,
                          size: graphicSize * 0.44,
                          color: palette.primary,
                        ),
                      if (secondaryIcon != null)
                        Positioned(
                          right: graphicSize * 0.12,
                          bottom: graphicSize * 0.12,
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.tint(AppColors.black, 0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              secondaryIcon,
                              size: AppSizes.iconMd,
                              color: palette.primaryDark,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSizes.lg),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: palette.primaryLight,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    badgeLabel,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: palette.primaryDark,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
                const SizedBox(height: AppSizes.spaceBtwItems),
                Text(
                  title,
                  style: AppTextStyles.h1.copyWith(fontSize: 22),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  subTitle,
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
