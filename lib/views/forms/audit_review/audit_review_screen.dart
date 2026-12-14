import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/views/forms/audit_review/widgets/audit_review_bottom_bar.dart';
import 'package:meepl_air_quality_audit/views/forms/audit_review/widgets/audit_review_section_tile.dart';
import 'package:meepl_air_quality_audit/views/forms/audit_review/widgets/audit_review_summary_card.dart';

/// Final review of sections A–J before mock submission.
class AuditReviewScreen extends StatelessWidget {
  const AuditReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DailyDatasheetController>();
    final audits = Get.find<AuditController>();
    if (!c.hasAudit) return const Scaffold(body: SizedBox.shrink());
    return GetBuilder<DailyDatasheetController>(
      id: 'progress',
      builder: (_) {
        final allDone = c.completedCount == c.sectionCount;
        return Scaffold(
          appBar: AppBar(
            leading: AppBackButton.maybeFor(context),
            title: const Text('Final Review'),
          ),
          body: SafeArea(
            top: false,
            bottom: false,
            child: ListView(padding: const EdgeInsets.all(AppSizes.md), children: [
              AuditReviewSummaryCard(c: c),
              const SizedBox(height: AppSizes.smMd),
              for (var i = 0; i < c.sectionCount; i++) AuditReviewSectionTile(c: c, index: i),
              const SizedBox(height: AppSizes.sm),
              Text(
                  'All sections are saved locally in SQLite. Final submission requires internet connectivity and uploads all signatures.',
                  style: AppTextStyles.caption),
            ]),
          ),
          bottomNavigationBar: AuditReviewBottomBar(
            c: c,
            audits: audits,
            allDone: allDone,
          ),
        );
      },
    );
  }
}
