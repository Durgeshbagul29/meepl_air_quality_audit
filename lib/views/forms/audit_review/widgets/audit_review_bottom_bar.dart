import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';

/// Bottom action bar on the final review screen with Save Draft, Preview, and Final Submit actions.
class AuditReviewBottomBar extends StatelessWidget {
  const AuditReviewBottomBar({
    super.key,
    required this.c,
    required this.audits,
    required this.allDone,
  });

  final DailyDatasheetController c;
  final AuditController audits;
  final bool allDone;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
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
    );
  }
}
