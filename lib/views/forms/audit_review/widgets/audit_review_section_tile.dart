import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

/// Section completion row in the final review screen with missing items preview and tap-to-jump.
class AuditReviewSectionTile extends StatelessWidget {
  const AuditReviewSectionTile({super.key, required this.c, required this.index});
  final DailyDatasheetController c;
  final int index;

  @override
  Widget build(BuildContext context) {
    final info = AppConstants.sections[index];
    final done = c.isComplete(index);
    final missing = c.missing(index);
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.cardRadiusSm),
      child: CommonCard(
        padding: const EdgeInsets.all(AppSizes.smMd),
        onTap: () {
          c.goTo(index);
          Get.back();
        },
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CircleAvatar(
            radius: AppSizes.iconSm,
            backgroundColor: done ? AppColors.success : AppColors.warning,
            child: done
                ? const Icon(Iconsax.tick_circle, size: AppSizes.iconSmMd, color: Colors.white)
                : Text(info.letter, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: AppSizes.smMd),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(info.full, style: AppTextStyles.bodyBold),
              const SizedBox(height: AppSizes.xxs),
              Text(done ? 'Complete' : '${missing.length} item(s) pending', style: AppTextStyles.caption),
              if (!done)
                for (final m in missing.take(3))
                  Padding(
                    padding: const EdgeInsets.only(top: AppSizes.xxs),
                    child: Text('• $m', style: const TextStyle(fontSize: AppSizes.fontSizeXs, color: AppColors.error)),
                  ),
              if (!done && missing.length > 3)
                Text('• +${missing.length - 3} more',
                    style: const TextStyle(fontSize: AppSizes.fontSizeXs, color: AppColors.error)),
            ]),
          ),
          const Icon(Iconsax.arrow_right_3, color: AppColors.textSecondary),
        ]),
      ),
    );
  }
}
