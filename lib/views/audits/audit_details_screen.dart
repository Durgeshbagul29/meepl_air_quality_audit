import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';
import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/empty_state_widget.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/status_badge.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/sync_status_badge.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';
import 'package:meepl_air_quality_audit/utils/popups/loaders.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/image_preview_widget.dart';

class AuditDetailsScreen extends StatelessWidget {
  const AuditDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AuditController>();
    final v = Get.find<ValidationService>();
    final id = Get.arguments as String?;
    return Obx(() {
      ctrl.version.value;
      final a = id == null ? null : ctrl.byId(id);
      if (a == null) {
        return Scaffold(
          appBar: AppBar(
            leading: AppBackButton.maybeFor(context),
            title: const Text('Audit Details'),
          ),
          body: const SafeArea(
            top: false,
            child: EmptyStateWidget(title: 'Audit not found', message: 'It may have been deleted.'),
          ),
        );
      }
      final s = a.site;
      String f(double? d) => v.fmt(d);
      return Scaffold(
        appBar: AppBar(
          leading: AppBackButton.maybeFor(context),
          title: const Text('Audit Details'),
        ),
        body: SafeArea(
          top: false,
          child: ListView(padding: const EdgeInsets.all(AppSizes.md), children: [
          CommonCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(child: Text(s.projectName.isEmpty ? 'Untitled audit' : s.projectName, style: AppTextStyles.h2)),
                SyncStatusBadge(a.syncStatus, compact: true),
                const SizedBox(width: AppSizes.xsSm),
                StatusBadge(a.status),
              ]),
              const SizedBox(height: AppSizes.xsSm),
              _kv('Site ID', s.siteId),
              _kv('Report No.', s.reportNoSuffix.isEmpty ? '—' : s.reportNo),
              _kv('Monitoring date', DateTimeUtils.formatDate(s.monitoringDate)),
              _kv('Ward / Zone', s.ward),
              _kv('Developer / Contractor', s.developer),
              _kv('Audit type', s.auditType),
              _kv('Monitoring window', '${DateTimeUtils.displayTime(s.windowFrom)} – ${DateTimeUtils.displayTime(s.windowTo)}'),
              _kv('Audit Engineer', s.auditEngineer),
              if (a.isSample)
                const Padding(
                  padding: EdgeInsets.only(top: AppSizes.xsSm),
                  child: Text(
                    'Sample data',
                    style: TextStyle(
                      fontSize: AppSizes.fontSizeCaptionSm,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
            ]),
          ),
          const SizedBox(height: AppSizes.smMd),
          _card('Section completion (${ctrl.progressOf(a)}%)', Wrap(spacing: AppSizes.sm, runSpacing: AppSizes.sm, children: [
            for (var i = 0; i < AppConstants.sections.length; i++)
              Tooltip(
                message: AppConstants.sections[i].full,
                child: Chip(
                  avatar: Icon(v.isComplete(a, i) ? Iconsax.tick_circle5 : Iconsax.clock, size: AppSizes.iconSm,
                      color: v.isComplete(a, i) ? AppColors.success : AppColors.warning),
                  label: Text(AppConstants.sections[i].label.replaceFirst('SECTION ', 'Sec ')),
                  backgroundColor: Colors.white,
                ),
              ),
          ])),
          _card('Section C – Compliance', Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _kv('Deficiencies', '${a.deficiencyCount}'),
            _kv('Unanswered checks', '${a.unansweredChecks}'),
            if (a.compliancePhoto?.path != null && a.compliancePhoto!.path!.isNotEmpty) ...[
              const SizedBox(height: AppSizes.sm),
              const Text(
                'Supporting photograph',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: AppSizes.fontSizeSm,
                ),
              ),
              const SizedBox(height: AppSizes.xsSm),
              ImagePreviewWidget(
                path: a.compliancePhoto!.path,
                height: AppSizes.imgXl,
                fit: BoxFit.contain,
                placeholderText: 'No image',
              ),
            ] else
              _kv('Supporting photograph', 'None'),
          ])),
          _card('Section D – Hourly comparison', Column(children: [
            _kv('Hourly rows', '${s.hourCount}'),
            _kv('Valid pairs PM10 / PM2.5', '${v.validPairs(a, pm10: true)} / ${v.validPairs(a, pm10: false)}'),
            _kv('Avg. deviation PM10 (%)', f(v.averageDeviation(a, pm10: true))),
            _kv('Avg. deviation PM2.5 (%)', f(v.averageDeviation(a, pm10: false))),
          ])),
          _card('Section F – Statistical summary', Column(children: [
            _kv('Valid paired hours PM10 / PM2.5', '${_d(a.statistical.nPm10)} / ${_d(a.statistical.nPm25)}'),
            _kv('R² PM10 / PM2.5', '${_d(a.statistical.r2Pm10)} / ${_d(a.statistical.r2Pm25)}'),
            _kv('Mean bias PM10 / PM2.5', '${_d(a.statistical.biasPm10)} / ${_d(a.statistical.biasPm25)}'),
            _kv('RMSE PM10 / PM2.5', '${_d(a.statistical.rmsePm10)} / ${_d(a.statistical.rmsePm25)}'),
          ])),
          _card('Section G – Meteorological summary', Column(children: [
            for (final r in a.meteorological.rows)
              _kv(r.parameter, 'min ${_d(r.min)} • max ${_d(r.max)} • avg ${_d(r.avg)}'),
          ])),
          _card('Section H – Site observations', Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _kv('Activities', _d(a.observation.activities)),
            _kv('Dust control', a.observation.dustControls.isEmpty ? '—' : a.observation.dustControls.join(', ')),
            _kv('Photographs', _d(a.observation.photoNumbers)),
            if (a.observation.attachments.any((att) => !att.isPlaceholder && att.path != null && att.path!.isNotEmpty)) ...[
              const SizedBox(height: AppSizes.sm),
              const Text(
                'Attached photographs',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: AppSizes.fontSizeSm,
                ),
              ),
              const SizedBox(height: AppSizes.xsSm),
              for (final att in a.observation.attachments)
                if (!att.isPlaceholder && att.path != null && att.path!.isNotEmpty) ...[
                  Text(
                    att.label,
                    style: const TextStyle(
                      fontSize: AppSizes.fontSizeXs,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppSizes.xs),
                  ImagePreviewWidget(
                    path: att.path,
                    height: AppSizes.imgXl,
                    fit: BoxFit.contain,
                    placeholderText: 'No image',
                  ),
                  const SizedBox(height: AppSizes.sm),
                ],
            ],
          ])),
          _card('Section I – Conclusion', Column(children: [
            _kv('Classification', a.conclusion.selected == AppConstants.cProvisional
                ? AppConstants.provisionalText
                : (a.conclusion.selected ?? 'Not selected')),
            _kv('Recheck recommended', _d(a.conclusion.recheck)),
          ])),
          _card('Section J – Sign-off status', Column(children: [
            for (final so in a.signoffs)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSizes.xs),
                child: Row(children: [
                  Expanded(child: Text(so.role, style: AppTextStyles.body)),
                  StatusBadge(so.isSigned ? 'Signed' : 'Pending'),
                ]),
              ),
          ])),
          const SizedBox(height: AppSizes.sm),
          Wrap(spacing: AppSizes.cardRadiusSm, runSpacing: AppSizes.cardRadiusSm, children: [
            CommonButton(label: a.isDraftLike ? 'Continue Draft' : 'Edit Audit', icon: Iconsax.edit_2, onPressed: () => ctrl.openForEdit(a)),
            CommonButton(label: 'Preview Report', icon: Iconsax.document_text, secondary: true, onPressed: () => ctrl.openReport(a)),
            Obx(() => CommonButton(
                  label: ctrl.isSubmitting.value ? 'Submitting...' : 'Final Submit',
                  icon: Iconsax.send_2,
                  secondary: true,
                  onPressed: ctrl.isSubmitting.value ? null : () => _submit(ctrl, v, a),
                )),
          ]),
          const SizedBox(height: AppSizes.lg),
        ]),
        ),
      );
    });
  }

  Future<void> _submit(AuditController ctrl, ValidationService v, AuditModel a) async {
    if (a.status == AppConstants.stSubmitted) {
      AppLoaders.infoSnackBar(
        title: 'Already submitted',
        message: 'This audit has already been submitted.',
      );
      return;
    }
    final done = v.completedSections(a);
    if (done < AppConstants.sections.length) {
      AppHelpers.warning(
        'Complete all sections before submitting ($done of ${AppConstants.sections.length} done).',
      );
      return;
    }
    final ok = await ConfirmationDialog.show(
      title: 'Submit audit?',
      message:
          'This will synchronize all sections and signature PNGs with the server and mark the audit Submitted.',
      confirmLabel: 'Submit',
    );
    if (!ok) return;
    await ctrl.submitAudit(a);
  }

  static String _d(String s) => s.trim().isEmpty ? '—' : s;

  Widget _card(String title, Widget child) => Padding(
        padding: const EdgeInsets.only(bottom: AppSizes.smMd),
        child: CommonCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: AppTextStyles.h3),
            const SizedBox(height: AppSizes.sm),
            child,
          ]),
        ),
      );

  Widget _kv(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.xxs),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(flex: 4, child: Text(k, style: AppTextStyles.caption)),
          Expanded(flex: 5, child: Text(v.isEmpty ? '—' : v, style: AppTextStyles.body)),
        ]),
      );
}
