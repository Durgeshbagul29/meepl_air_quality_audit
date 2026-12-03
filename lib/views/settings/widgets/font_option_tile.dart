import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/enums.dart';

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
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 58),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? palette.primaryLight : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? palette.primary : AppColors.border,
            width: selected ? 1.8 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected ? palette.primary : AppColors.lightGrey,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Aa',
                style: TextStyle(
                  fontFamily: option.fontFamily,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: selected ? Colors.white : palette.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    option.label,
                    style: TextStyle(
                      fontFamily: option.fontFamily,
                      fontSize: 13.5,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                      color: palette.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (isDefault) ...[
                    const SizedBox(height: 2),
                    Text(
                      'Default',
                      style: TextStyle(
                        fontFamily: option.fontFamily,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: palette.primaryDark,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (selected)
              Icon(Iconsax.tick_circle5, size: 18, color: palette.primary),
          ],
        ),
      ),
    );
  }
}
