import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/enums.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class ThemeOptionTile extends StatelessWidget {
  const ThemeOptionTile({
    super.key,
    required this.option,
    required this.selected,
    required this.onTap,
    this.isDefault = false,
  });

  final AppColorTheme option;
  final bool selected;
  final VoidCallback onTap;
  final bool isDefault;

  @override
  Widget build(BuildContext context) {
    final optionPalette = AppColors.paletteFor(option);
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
          color: selected ? optionPalette.primaryLight : Colors.white,
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
          border: Border.all(
            color: selected ? optionPalette.primary : AppColors.border,
            width: selected ? AppSizes.borderWidthBold : AppSizes.borderWidth,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: AppSizes.iconBack,
              height: AppSizes.iconBack,
              decoration: BoxDecoration(
                color: optionPalette.primary,
                shape: BoxShape.circle,
                border: Border.all(
                  color: optionPalette.primaryDark,
                  width: AppSizes.borderWidthThick,
                ),
              ),
              child: selected
                  ? const Icon(
                      Iconsax.check,
                      size: AppSizes.fontSizeSm,
                      color: Colors.white,
                    )
                  : null,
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
                      fontSize: AppSizes.fontSizeSm,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: optionPalette.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (isDefault) ...[
                    const SizedBox(height: AppSizes.xxs),
                    Text(
                      'Default',
                      style: TextStyle(
                        fontSize: AppSizes.fontSizeXxs,
                        fontWeight: FontWeight.w600,
                        color: optionPalette.primaryDark,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
