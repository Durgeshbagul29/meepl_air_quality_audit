import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/empty_state_widget.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/status_badge.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/sync_status_badge.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/models/sb_compliance_model.dart';
import 'package:meepl_air_quality_audit/models/sc_hourly_reading_model.dart';
import 'package:meepl_air_quality_audit/models/sf_observation_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';
import 'package:meepl_air_quality_audit/utils/popups/loaders.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_g_conclusion.dart';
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
            child: EmptyStateWidget(
              title: 'Audit not found',
              message: 'It may have been deleted.',
            ),
          ),
        );
      }

      final s = a.site;
      final g = a.gravimetric;
      final con = a.conclusion;
      final obs = a.observation;
      final stat = a.statistical;
      String f(double? d) => v.fmt(d);

      final obsPhotos = obs.attachments
          .where((att) => att.path != null && att.path!.trim().isNotEmpty)
          .toList();

      return Scaffold(
        appBar: AppBar(
          leading: AppBackButton.maybeFor(context),
          title: const Text('Audit Details'),
        ),
        body: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.all(AppSizes.md),
            children: [
              CommonCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            s.projectName.isEmpty ? 'Untitled audit' : s.projectName,
                            style: AppTextStyles.h2,
                          ),
                        ),
                        SyncStatusBadge(a.syncStatus, compact: true),
                        const SizedBox(width: AppSizes.xsSm),
                        StatusBadge(a.status),
                      ],
                    ),
                    const SizedBox(height: AppSizes.xsSm),
                    _kv('Audit ID', a.id),
                    _kv('Site ID', s.siteId),
                    _kv('Report No.', s.reportNoSuffix.isEmpty ? '—' : s.reportNo),
                    _kv('Monitoring date', DateTimeUtils.formatDate(s.monitoringDate)),
                    _kv('Audit type', s.auditType),
                    _kv(
                      'Monitoring window',
                      (s.windowFrom.isEmpty && s.windowTo.isEmpty)
                          ? '—'
                          : '${DateTimeUtils.displayTime(s.windowFrom)} – ${DateTimeUtils.displayTime(s.windowTo)}',
                    ),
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
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.smMd),
              _card(
                'Section completion (${ctrl.progressOf(a)}%)',
                Wrap(
                  spacing: AppSizes.sm,
                  runSpacing: AppSizes.sm,
                  children: [
                    for (var i = 0; i < AppConstants.sections.length; i++)
                      Tooltip(
                        message: AppConstants.sections[i].full,
                        child: Chip(
                          avatar: Icon(
                            v.isComplete(a, i) ? Iconsax.tick_circle5 : Iconsax.clock,
                            size: AppSizes.iconSm,
                            color: v.isComplete(a, i) ? AppColors.success : AppColors.warning,
                          ),
                          label: Text(
                            AppConstants.sections[i].label.replaceFirst('SECTION ', 'Sec '),
                          ),
                          backgroundColor: Colors.white,
                        ),
                      ),
                  ],
                ),
              ),
              _card(
                'Section A – Site and Monitoring Details',
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _kv('Ward / Zone', s.ward),
                    _kv('Developer / Contractor', s.developer),
                    _kv('Project name', s.projectName),
                    _kv('Site address', s.address),
                    _kv('Site contact name', s.contactName),
                    _kv('Site contact mobile', s.contactMobile),
                    _kv(
                      'Project cost category',
                      AppConstants.costCategories[s.costCategory] ?? s.costCategory,
                    ),
                    const Divider(height: AppSizes.md),
                    _kv('Monitor vendor', s.monitorVendor),
                    _kv('Make / Model', s.makeModel),
                    _kv('Device ID', s.deviceId),
                    _kv('Registered GPS', _coords(s.regLat, s.regLng)),
                    _kv('Observed GPS', _coords(s.obsLat, s.obsLng)),
                    const Divider(height: AppSizes.md),
                    _kv('Weather at start', s.weather),
                    _kv('Construction site status', s.siteStatus),
                    _kv('Sensor-based Equipment', s.sensorStatus),
                    _kv('Beta Attenuated Monitor', s.bamStatus),
                    _kv('Van number', s.vanNumber),
                    _kv('Name of Team Member 1', s.teamMember1),
                    _kv('Name of Team Member 2', s.teamMember2),
                    _kv(
                      'Ref. inlet to sensor/BAM distance (m)',
                      s.inletDistance,
                    ),
                    _kv('Sensor inlet height', s.sensorInletHeight),
                    _kv('BAM inlet height', s.bamInletHeight),
                    _photoBlock('Sensor inlet photograph', s.sensorInletPhoto),
                    _photoBlock('BAM inlet photograph', s.bamInletPhoto),
                  ],
                ),
              ),
              _card(
                'Section B – Compliance',
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _kv('Deficiencies', '${a.deficiencyCount}'),
                    _kv('Unanswered checks', '${a.unansweredChecks}'),
                    const SizedBox(height: AppSizes.sm),
                    for (final c in a.compliance) _complianceTile(c),
                    if (a.compliancePhotos.isEmpty)
                      _photoBlock('Supporting photographs', null)
                    else
                      for (var i = 0; i < a.compliancePhotos.length; i++)
                        _photoBlock(
                          a.compliancePhotos.length == 1
                              ? 'Supporting photograph'
                              : 'Supporting photograph ${i + 1}',
                          a.compliancePhotos[i],
                        ),
                  ],
                ),
              ),
              _card(
                'Section C – Hourly comparison',
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _kv('Hourly rows', '${s.hourCount}'),
                    _kv(
                      'Valid pairs PM10 / PM2.5',
                      '${v.validPairs(a, pm10: true)} / ${v.validPairs(a, pm10: false)}',
                    ),
                    _kv('Avg. deviation PM10 (%)', f(v.averageDeviation(a, pm10: true))),
                    _kv('Avg. deviation PM2.5 (%)', f(v.averageDeviation(a, pm10: false))),
                    const SizedBox(height: AppSizes.sm),
                    _hourlyTable(a.hourly.take(s.hourCount).toList(), v),
                  ],
                ),
              ),
              _card(
                'Section D – Gravimetric comparison',
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!s.is8h)
                      _kv(
                        'Applicability',
                        'Not applicable (${s.auditType.isEmpty ? "4-h / non-8h audit" : s.auditType})',
                      ),
                    _kv('NABL report number', g.nablReportNo),
                    _kv('Results entered', g.resultsEntered ? 'Yes' : 'No'),
                    _kv('Provisional (awaited)', g.provisional ? 'Yes' : 'No'),
                    _kv('Not applicable (BAM-only)', g.notApplicable ? 'Yes' : 'No'),
                    if (s.is8h || g.rows.any((r) =>
                        r.sensorAvg.isNotEmpty ||
                        r.bamAvg.isNotEmpty ||
                        r.gravimetric.isNotEmpty)) ...[
                      const SizedBox(height: AppSizes.sm),
                      _gravimetricTable(g.rows),
                    ],
                  ],
                ),
              ),
              _card(
                'Section E – Statistical summary',
                Column(
                  children: [
                    _kv(
                      'Valid paired hours PM10 / PM2.5',
                      '${_d(stat.nPm10)} / ${_d(stat.nPm25)}',
                    ),
                    _kv('R² PM10 / PM2.5', '${_d(stat.r2Pm10)} / ${_d(stat.r2Pm25)}'),
                    _kv(
                      'Mean bias PM10 / PM2.5',
                      '${_d(stat.biasPm10)} / ${_d(stat.biasPm25)}',
                    ),
                    _kv(
                      'RMSE PM10 / PM2.5',
                      '${_d(stat.rmsePm10)} / ${_d(stat.rmsePm25)}',
                    ),
                  ],
                ),
              ),
              _card(
                'Section F – Site observations',
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _kv('Activities', _d(obs.activities)),
                    _kv(
                      'Dust control',
                      obs.dustControls.isEmpty ? '—' : obs.dustControls.join(', '),
                    ),
                    _kv('Interruptions', _d(obs.interruptions)),
                    _kv('Photographs', _d(obs.photoNumbers)),
                    _kv('Raw data file', _d(obs.rawDataFile)),
                    _kv('Other observations', _d(obs.other)),
                    if (obsPhotos.isEmpty)
                      _kv('Attached photographs', 'None')
                    else ...[
                      const SizedBox(height: AppSizes.sm),
                      const Text(
                        'Attached photographs',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: AppSizes.fontSizeSm,
                        ),
                      ),
                      const SizedBox(height: AppSizes.xsSm),
                      for (var i = 0; i < obsPhotos.length; i++)
                        _photoBlock(
                          obsPhotos[i].label.trim().isEmpty
                              ? 'Photo ${i + 1}'
                              : obsPhotos[i].label,
                          obsPhotos[i],
                          showEmptyKv: false,
                        ),
                    ],
                  ],
                ),
              ),
              _card(
                'Section G – Conclusion',
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppSizes.xxs),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 4,
                            child: Text('Classification', style: AppTextStyles.caption),
                          ),
                          Expanded(
                            flex: 5,
                            child: Text(
                              con.selected ?? 'Not selected',
                              style: AppTextStyles.body.copyWith(
                                color: con.selected == null
                                    ? AppColors.textPrimary
                                    : SectionGConclusion.colorForOption(con.selected),
                                fontWeight: con.selected == null
                                    ? FontWeight.w400
                                    : FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (con.selected != null &&
                        AppConstants.conclusionTemplates.containsKey(con.selected)) ...[
                      const SizedBox(height: AppSizes.xsSm),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(AppSizes.sm),
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          SectionGConclusion.render(
                            con.selected!,
                            con.values[con.selected!] ?? const {},
                          ),
                          style: AppTextStyles.body,
                        ),
                      ),
                      const SizedBox(height: AppSizes.xsSm),
                    ],
                    _kv('Recheck recommended', _d(con.recheck)),
                    _kv(
                      'Corrective actions',
                      _correctiveText(con.corrective),
                    ),
                    if (con.otherCorrective.trim().isNotEmpty)
                      _kv('Other corrective details', con.otherCorrective),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.sm),
              Wrap(
                spacing: AppSizes.cardRadiusSm,
                runSpacing: AppSizes.cardRadiusSm,
                children: [
                  CommonButton(
                    label: a.isDraftLike ? 'Continue Draft' : 'Edit Audit',
                    icon: Iconsax.edit_2,
                    onPressed: () => ctrl.openForEdit(a),
                  ),
                  CommonButton(
                    label: 'Preview Report',
                    icon: Iconsax.document_text,
                    secondary: true,
                    onPressed: () => ctrl.openReport(a),
                  ),
                  Obx(
                    () => CommonButton(
                      label: ctrl.isSubmitting.value ? 'Submitting...' : 'Final Submit',
                      icon: Iconsax.send_2,
                      secondary: true,
                      onPressed: ctrl.isSubmitting.value ? null : () => _submit(ctrl, v, a),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.lg),
            ],
          ),
        ),
      );
    });
  }

  Widget _photoBlock(
    String label,
    AttachmentModel? attachment, {
    bool showEmptyKv = true,
  }) {
    final path = attachment?.path?.trim();
    if (path == null || path.isEmpty) {
      return showEmptyKv ? _kv(label, 'None') : const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: AppSizes.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: AppSizes.fontSizeSm,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppSizes.xsSm),
          ImagePreviewWidget(
            path: path,
            height: AppSizes.imgXl,
            fit: BoxFit.contain,
            placeholderText: 'No image',
          ),
        ],
      ),
    );
  }

  Widget _complianceTile(ComplianceModel c) {
    final answerText = c.answerYes == null
        ? 'Unanswered'
        : (c.answerYes! ? 'Yes' : 'No');
    final badgeColor = c.answerYes == null
        ? AppColors.textSecondary
        : (c.isDeficiency ? AppColors.error : AppColors.success);

    return Container(
      margin: const EdgeInsets.only(bottom: AppSizes.xsSm),
      padding: const EdgeInsets.all(AppSizes.sm),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
        border: Border.all(
          color: c.isDeficiency ? AppColors.error.withValues(alpha: 0.4) : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  '${c.code}. ${c.text}',
                  style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(width: AppSizes.xsSm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.xsSm,
                  vertical: AppSizes.xxs,
                ),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppSizes.borderRadiusSm),
                ),
                child: Text(
                  c.isDeficiency ? '$answerText (Deficiency)' : answerText,
                  style: TextStyle(
                    fontSize: AppSizes.fontSizeXs,
                    fontWeight: FontWeight.w600,
                    color: badgeColor,
                  ),
                ),
              ),
            ],
          ),
          if (c.clause.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: AppSizes.xxs),
              child: Text('Clause: ${c.clause}', style: AppTextStyles.caption),
            ),
          if (c.photoNo.trim().isNotEmpty || c.remark.trim().isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: AppSizes.xxs),
              child: Text(
                [
                  if (c.photoNo.trim().isNotEmpty) 'Photo: ${c.photoNo.trim()}',
                  if (c.remark.trim().isNotEmpty) 'Remark: ${c.remark.trim()}',
                ].join('  •  '),
                style: AppTextStyles.caption,
              ),
            ),
        ],
      ),
    );
  }

  Widget _hourlyTable(List<HourlyReadingModel> rows, ValidationService v) {
    if (rows.isEmpty) {
      return Text('No hourly rows', style: AppTextStyles.caption);
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowHeight: 36,
        dataRowMinHeight: 34,
        dataRowMaxHeight: 44,
        columnSpacing: AppSizes.md,
        horizontalMargin: AppSizes.xsSm,
        headingTextStyle: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700),
        dataTextStyle: AppTextStyles.caption,
        columns: const [
          DataColumn(label: Text('Hr')),
          DataColumn(label: Text('Time')),
          DataColumn(label: Text('S.PM10')),
          DataColumn(label: Text('B.PM10')),
          DataColumn(label: Text('Dev10%')),
          DataColumn(label: Text('S.PM2.5')),
          DataColumn(label: Text('B.PM2.5')),
          DataColumn(label: Text('Dev2.5%')),
          DataColumn(label: Text('Status')),
          DataColumn(label: Text('Remarks')),
        ],
        rows: [
          for (final r in rows)
            DataRow(
              color: r.invalid
                  ? WidgetStatePropertyAll(AppColors.warning.withValues(alpha: 0.1))
                  : null,
              cells: [
                DataCell(Text('H${r.hour}')),
                DataCell(Text(_d(r.timeSlot))),
                DataCell(Text(_d(r.sensorPm10))),
                DataCell(Text(_d(r.bamPm10))),
                DataCell(Text(v.fmt(v.deviation(r.sensorPm10, r.bamPm10)))),
                DataCell(Text(_d(r.sensorPm25))),
                DataCell(Text(_d(r.bamPm25))),
                DataCell(Text(v.fmt(v.deviation(r.sensorPm25, r.bamPm25)))),
                DataCell(Text(r.invalid ? 'INV' : 'OK')),
                DataCell(Text(_d(r.remarks))),
              ],
            ),
        ],
      ),
    );
  }

  Widget _gravimetricTable(List<dynamic> rows) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowHeight: 36,
        dataRowMinHeight: 34,
        dataRowMaxHeight: 44,
        columnSpacing: AppSizes.md,
        horizontalMargin: AppSizes.xsSm,
        headingTextStyle: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700),
        dataTextStyle: AppTextStyles.caption,
        columns: const [
          DataColumn(label: Text('Parameter')),
          DataColumn(label: Text('Sensor 8-h')),
          DataColumn(label: Text('BAM 8-h')),
          DataColumn(label: Text('Gravimetric')),
          DataColumn(label: Text('Sensor vs Grav %')),
          DataColumn(label: Text('BAM vs Grav %')),
        ],
        rows: [
          for (final r in rows)
            DataRow(
              cells: [
                DataCell(Text(r.parameter, style: const TextStyle(fontWeight: FontWeight.w600))),
                DataCell(Text(_d(r.sensorAvg))),
                DataCell(Text(_d(r.bamAvg))),
                DataCell(Text(_d(r.gravimetric))),
                DataCell(Text(_d(r.sensorVsGravPct))),
                DataCell(Text(_d(r.bamVsGravPct))),
              ],
            ),
        ],
      ),
    );
  }

  static String _coords(String lat, String lng) {
    final la = lat.trim();
    final ln = lng.trim();
    if (la.isEmpty && ln.isEmpty) return '—';
    return '${la.isEmpty ? '—' : la}, ${ln.isEmpty ? '—' : ln}';
  }

  static String _correctiveText(Set<String> ids) {
    if (ids.isEmpty) return 'None';
    final lookup = <String, String>{
      for (final item in AppConstants.correctiveA) item[0]: item[1],
      for (final item in AppConstants.correctiveB) item[0]: item[1],
    };
    return ids.map((id) => lookup[id] ?? id).join('\n• ').replaceFirstMapped(
          RegExp(r'^'),
          (_) => '• ',
        );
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
          'This will synchronize all sections with the server and mark the audit Submitted.',
      confirmLabel: 'Submit',
    );
    if (!ok) return;
    await ctrl.submitAudit(a);
  }

  static String _d(String s) => s.trim().isEmpty ? '—' : s;

  Widget _card(String title, Widget child) => Padding(
        padding: const EdgeInsets.only(bottom: AppSizes.smMd),
        child: CommonCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTextStyles.h3),
              const SizedBox(height: AppSizes.sm),
              child,
            ],
          ),
        ),
      );

  Widget _kv(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.xxs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 4, child: Text(k, style: AppTextStyles.caption)),
            Expanded(flex: 5, child: Text(v.isEmpty ? '—' : v, style: AppTextStyles.body)),
          ],
        ),
      );
}
