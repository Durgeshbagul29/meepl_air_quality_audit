import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/app_text.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Footer section displayed below the Login form card.
class LoginFooter extends StatelessWidget {
  const LoginFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final palette = AppColors.of(context);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Iconsax.shield_tick,
              size: AppSizes.iconSm,
              color: palette.primary,
            ),
            const SizedBox(width: AppSizes.xs),
            Flexible(
              child: Text(
                AppText.loginSecurityNote,
                textAlign: TextAlign.center,
                style: textTheme.labelMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSizes.sm),
        Text(
          AppText.copyrightNotice,
          textAlign: TextAlign.center,
          style: textTheme.labelMedium?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: AppSizes.xs),
        Text(
          AppText.appVersion,
          textAlign: TextAlign.center,
          style: textTheme.labelMedium?.copyWith(
            color: AppColors.darkGrey,
          ),
        ),
      ],
    );
  }
}
