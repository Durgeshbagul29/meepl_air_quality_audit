import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';
import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';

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
        final a = c.audit;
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
            CommonCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(a.site.projectName.isEmpty ? 'Untitled audit' : a.site.projectName, style: AppTextStyles.h2),
                const SizedBox(height: AppSizes.xs),
                Text('${a.site.siteId.isEmpty ? 'Site ID pending' : a.site.siteId} • ${a.site.auditType.isEmpty ? 'Audit type pending' : a.site.auditType}',
                    style: AppTextStyles.caption),
                const SizedBox(height: AppSizes.smMd),
                LinearProgressIndicator(value: c.percent / 100, minHeight: AppSizes.sm, backgroundColor: AppColors.of(context).primaryLight, color: AppColors.of(context).primary),
                const SizedBox(height: AppSizes.xsSm),
                Text('${c.completedCount} of ${c.sectionCount} sections complete (${c.percent}%) • Deficiencies in Section C: ${a.deficiencyCount}',
                    style: AppTextStyles.caption),
              ]),
            ),
            const SizedBox(height: AppSizes.smMd),
            for (var i = 0; i < c.sectionCount; i++) _row(c, i),
            const SizedBox(height: AppSizes.sm),
            Text('All sections are saved locally in SQLite. Final submission requires internet connectivity and uploads all signatures.',
                style: AppTextStyles.caption),
          ]),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSizes.smMd),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(children: [
                    Expanded(
                      child: CommonButton(
                        label: 'Save Draft',
                        icon: Iconsax.save_2,
                        secondary: true,
                        expand: true,
                        onPressed: c.saveDraft,
                      ),
                    ),
                    const SizedBox(width: AppSizes.sm),
                    Expanded(
                      child: CommonButton(
                        label: 'Preview',
                        icon: Iconsax.document_text,
                        secondary: true,
                        expand: true,
                        onPressed: () async {
                          await c.saveDraft(silent: true);
                          audits.openReport(c.audit);
                        },
                      ),
                    ),
                  ]),
                  const SizedBox(height: AppSizes.sm),
                  Obx(() => CommonButton(
                        label: audits.isSubmitting.value ? 'Submitting...' : 'Final Submit',
                        icon: Iconsax.send_2,
                        expand: true,
                        onPressed: audits.isSubmitting.value
                            ? null
                            : () async {
                                if (!allDone) {
                                  AppHelpers.warning('Complete all sections before submitting.');
                                  return;
                                }
                                final ok = await ConfirmationDialog.show(
                                  title: 'Submit audit?',
                                  message:
                                      'This will synchronize all sections and signature PNGs with the server and mark the audit Submitted.',
                                  confirmLabel: 'Submit',
                                );
                                if (!ok) return;
                                await c.saveDraft(silent: true);
                                if (await audits.submitAudit(c.audit)) {
                                  c.dirty = false;
                                  NavigationController.instance.resetIndex();
                                  Get.offAllNamed(RouteNames.navigationMenu);
                                }
                              },
                      )),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _row(DailyDatasheetController c, int i) {
    final info = AppConstants.sections[i];
    final done = c.isComplete(i);
    final missing = c.missing(i);
    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.cardRadiusSm),
      child: CommonCard(
        padding: const EdgeInsets.all(AppSizes.smMd),
        onTap: () {
          c.goTo(i);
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
                Text('• +${missing.length - 3} more', style: const TextStyle(fontSize: AppSizes.fontSizeXs, color: AppColors.error)),
            ]),
          ),
          const Icon(Iconsax.arrow_right_3, color: AppColors.textSecondary),
        ]),
      ),
    );
  }
}
