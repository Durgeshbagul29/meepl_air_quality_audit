import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/enums.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class FontOptionTile extends StatelessWidget {
  const FontOptionTile({
    super.key,
    required this.option,
    required this.selected,
    required this.palette,
    required this.onTap,
    this.isDefault = false,
  });

  final AppFontOption option;
  final bool selected;
  final AppThemePalette palette;
  final VoidCallback onTap;
  final bool isDefault;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: AppSizes.appBarHeight + AppSizes.xxs),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.smMd,
          vertical: AppSizes.cardRadiusSm,
        ),
        decoration: BoxDecoration(
          color: selected ? palette.primaryLight : Colors.white,
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
          border: Border.all(
            color: selected ? palette.primary : AppColors.border,
            width: selected ? AppSizes.borderWidthBold : AppSizes.borderWidth,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: AppSizes.lg + AppSizes.xs,
              height: AppSizes.lg + AppSizes.xs,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? palette.primary : AppColors.lightGrey,
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
              ),
              child: Text(
                'Aa',
                style: TextStyle(
                  fontFamily: option.fontFamily,
                  fontSize: AppSizes.fontSizeSm,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : palette.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: AppSizes.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    option.label,
                    style: TextStyle(
                      fontFamily: option.fontFamily,
                      fontSize: AppSizes.fontSizeSm,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: palette.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (isDefault) ...[
                    const SizedBox(height: AppSizes.xxs),
                    Text(
                      'Default',
                      style: TextStyle(
                        fontFamily: option.fontFamily,
                        fontSize: AppSizes.fontSizeXxs,
                        fontWeight: FontWeight.w600,
                        color: palette.primaryDark,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (selected)
              Icon(
                Iconsax.tick_circle5,
                size: AppSizes.iconSmMd,
                color: palette.primary,
              ),
          ],
        ),
      ),
    );
  }
}
