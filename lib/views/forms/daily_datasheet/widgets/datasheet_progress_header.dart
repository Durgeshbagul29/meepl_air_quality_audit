import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/states/sync_status_badge.dart';
import 'package:meepl_air_quality_audit/controllers/audit_sync_controller.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Progress header showing section completion, sync status, and section tabs for the daily datasheet.
class DatasheetProgressHeader extends StatelessWidget {
  const DatasheetProgressHeader({super.key, required this.c});
  final DailyDatasheetController c;

  @override
  Widget build(BuildContext context) {
    if (!c.hasAudit) return const SizedBox.shrink();
    final cur = c.currentSection.value;
    final info = AppConstants.sections[cur];
    final palette = AppColors.of(context);
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(
        AppSizes.md,
        AppSizes.cardRadiusSm,
        AppSizes.md,
        AppSizes.sm,
      ),
      child: Column(children: [
        Row(children: [
          Expanded(
            child: Text(
                '${info.label} of ${AppConstants.sections.last.letter}  •  ${c.completedCount}/${c.sectionCount} sections complete',
                style: const TextStyle(fontSize: AppSizes.fontSizeXs, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
          ),
          Obx(() {
            final saving = c.isSaving.value;
            final online = Get.isRegistered<AuditSyncController>()
                ? Get.find<AuditSyncController>().isOnline.value
                : true;
            if (saving) {
              return Text(
                'Saving...',
                style: TextStyle(fontSize: AppSizes.fontSizeCaptionSm, fontWeight: FontWeight.w600, color: palette.primary),
              );
            }
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!online)
                  const Padding(
                    padding: EdgeInsets.only(right: AppSizes.xsSm),
                    child: Icon(Iconsax.wifi_square, size: AppSizes.iconXs, color: AppColors.warning),
                  ),
                SyncStatusBadge(c.syncStatus.value, compact: true),
              ],
            );
          }),
          const SizedBox(width: AppSizes.sm),
          Text('${c.percent}%', style: TextStyle(fontWeight: FontWeight.w700, color: palette.primary)),
        ]),
        const SizedBox(height: AppSizes.xsSm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          child: LinearProgressIndicator(
            value: c.percent / 100,
            minHeight: AppSizes.xsSm,
            backgroundColor: palette.primaryLight,
            color: palette.primary,
          ),
        ),
        const SizedBox(height: AppSizes.sm),
        SizedBox(
          height: AppSizes.xxl,
          child: ListView.separated(
            controller: c.tabScroll,
            scrollDirection: Axis.horizontal,
            itemCount: c.sectionCount,
            separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
            itemBuilder: (_, i) {
              final sel = i == cur;
              final done = c.isComplete(i);
              return InkWell(
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
                onTap: () => c.goTo(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.smMd),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: sel ? palette.primary : (done ? palette.primaryLight : Colors.white),
                    borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
                    border: Border.all(color: sel || done ? palette.primary : AppColors.border),
                  ),
                  child: Row(children: [
                    if (done && !sel)
                      Padding(
                        padding: const EdgeInsets.only(right: AppSizes.xsSm),
                        child: Icon(Iconsax.tick_circle, size: AppSizes.fontSizeSm, color: palette.primary),
                      ),
                    Text(AppConstants.sections[i].letter,
                        style: TextStyle(fontWeight: FontWeight.w700, color: sel ? Colors.white : palette.primaryDark)),
                  ]),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}
