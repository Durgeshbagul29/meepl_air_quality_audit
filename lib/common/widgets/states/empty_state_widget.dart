import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({super.key, required this.title, this.message, this.icon = Iconsax.directbox_default, this.action});
  final String title;
  final String? message;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.xl),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            padding: const EdgeInsets.all(AppSizes.mdLg),
            decoration: BoxDecoration(color: palette.primaryLight, shape: BoxShape.circle),
            child: Icon(icon, size: AppSizes.iconXl, color: palette.primary),
          ),
          const SizedBox(height: AppSizes.md),
          Text(title, style: AppTextStyles.h3, textAlign: TextAlign.center),
          if (message != null) ...[
            const SizedBox(height: AppSizes.xsSm),
            Text(message!, style: AppTextStyles.caption, textAlign: TextAlign.center),
          ],
          if (action != null) ...[const SizedBox(height: AppSizes.md), action!],
        ]),
      ),
    );
  }
}
