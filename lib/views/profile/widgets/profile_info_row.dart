import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

/// Key-value detail row with leading icon used inside [ProfileInfoCard].
class ProfileInfoRow extends StatelessWidget {
  const ProfileInfoRow({
    super.key,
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
