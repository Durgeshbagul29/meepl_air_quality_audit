import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

/// Top summary card on the final review screen showing project info and overall completion.
class AuditReviewSummaryCard extends StatelessWidget {
  const AuditReviewSummaryCard({super.key, required this.c});
  final DailyDatasheetController c;

  @override
  Widget build(BuildContext context) {
    final a = c.audit;
    return CommonCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(a.site.projectName.isEmpty ? 'Untitled audit' : a.site.projectName, style: AppTextStyles.h2),
        const SizedBox(height: AppSizes.xs),
        Text(
            '${a.site.siteId.isEmpty ? 'Site ID pending' : a.site.siteId} • ${a.site.auditType.isEmpty ? 'Audit type pending' : a.site.auditType}',
            style: AppTextStyles.caption),
        const SizedBox(height: AppSizes.smMd),
        LinearProgressIndicator(
            value: c.percent / 100,
            minHeight: AppSizes.sm,
            backgroundColor: AppColors.of(context).primaryLight,
            color: AppColors.of(context).primary),
        const SizedBox(height: AppSizes.xsSm),
        Text(
            '${c.completedCount} of ${c.sectionCount} sections complete (${c.percent}%) • Deficiencies in Section C: ${a.deficiencyCount}',
            style: AppTextStyles.caption),
      ]),
    );
  }
}
