import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/empty_state_widget.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_g_conclusion.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_table.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/image_preview_widget.dart';

/// On-screen, five-page-style preview of Format D-01. No PDF is generated.
class ReportPreviewScreen extends StatefulWidget {
  const ReportPreviewScreen({super.key});

  @override
  State<ReportPreviewScreen> createState() => _ReportPreviewScreenState();
}

class _ReportPreviewScreenState extends State<ReportPreviewScreen> {
  final PageController _pc = PageController();
  int _page = 0;
  static const int _pages = 5;

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  void _go(int p) => _pc.animateToPage(p, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);

  @override
  Widget build(BuildContext context) {
    final id = Get.arguments as String?;
    final AuditModel? a = id == null ? null : Get.find<AuditController>().byId(id);
    if (a == null) {
      return Scaffold(
        appBar: AppBar(
          leading: AppBackButton.maybeFor(context),
          title: const Text('Report Preview'),
        ),
        body: const SafeArea(top: false, child: EmptyStateWidget(title: 'Audit not found')),
      );
    }
    final v = Get.find<ValidationService>();
    final builders = <Widget Function()>[
      () => _page1(a),
      () => _page2(a),
      () => _page3(a, v),
      () => _page4(a),
      () => _page5(a),
    ];
    final palette = AppColors.of(context);
    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        leading: AppBackButton.maybeFor(context),
        title: Text('Report Preview – Page ${_page + 1} of $_pages'),
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(children: [
        Container(
          width: double.infinity,
          color: palette.primaryLight,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.smMd,
            vertical: AppSizes.xsSm,
          ),
          child: Text('On-screen preview only – a PDF has not been generated. Page breaks are approximate.',
              style: TextStyle(fontSize: AppSizes.fontSizeCaptionSm, color: palette.primaryDark)),
        ),
        Expanded(
          child: PageView.builder(
            controller: _pc,
            itemCount: _pages,
            onPageChanged: (p) => setState(() => _page = p),
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.all(AppSizes.smMd),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSizes.cardRadiusXs),
                  border: Border.all(color: AppColors.border),
                  boxShadow: [BoxShadow(color: AppColors.tint(Colors.black, 0.08), blurRadius: AppSizes.cardRadiusSm)],
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSizes.borderRadiusXl),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    _letterhead(a, i + 1),
                    builders[i](),
                  ]),
                ),
              ),
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.smMd,
              AppSizes.xs,
              AppSizes.smMd,
              AppSizes.sm,
            ),
            child: Row(children: [
              OutlinedButton.icon(onPressed: _page == 0 ? null : () => _go(_page - 1), icon: const Icon(Iconsax.arrow_left_2), label: const Text('Prev')),
              Expanded(
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  for (var i = 0; i < _pages; i++)
                    Container(
                      width: AppSizes.sm,
                      height: AppSizes.sm,
                      margin: const EdgeInsets.symmetric(horizontal: AppSizes.xxs),
                      decoration: BoxDecoration(shape: BoxShape.circle, color: i == _page ? AppColors.primary : AppColors.border),
                    ),
                ]),
              ),
              OutlinedButton.icon(onPressed: _page == _pages - 1 ? null : () => _go(_page + 1), icon: const Icon(Iconsax.arrow_right_3), label: const Text('Next')),
            ]),
          ),
        ),
      ]),
      ),
    );
  }

  // ---- shared pieces --------------------------------------------------------------

  Widget _letterhead(AuditModel a, int page) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: AppSizes.smMd),
        padding: const EdgeInsets.only(bottom: AppSizes.sm),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppColors.primary,
              width: AppSizes.borderWidthBold,
            ),
          ),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(AppConstants.company, style: TextStyle(fontWeight: FontWeight.w800, color: AppColors.primaryDark, fontSize: AppSizes.fontSizeXs)),
          const SizedBox(height: AppSizes.xxs),
          const Text(AppConstants.projectTitle, style: TextStyle(fontSize: AppSizes.fontSizeXxs, color: AppColors.textSecondary)),
          const SizedBox(height: AppSizes.xsSm),
          Row(children: [
            const Expanded(child: Text('${AppConstants.formTitle} – ${AppConstants.formId}', style: TextStyle(fontWeight: FontWeight.w700, fontSize: AppSizes.fontSizeXs))),
            Text('Page $page / 5', style: const TextStyle(fontSize: AppSizes.fontSizeXxs)),
          ]),
          Text('Report No.: ${a.site.reportNo}${a.isSample ? '   (SAMPLE DATA)' : ''}', style: const TextStyle(fontSize: AppSizes.fontSizeXxs)),
        ]),
      );

  Widget _h(int i) => Padding(
        padding: const EdgeInsets.only(top: AppSizes.smMd, bottom: AppSizes.xsSm),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.sm,
            vertical: AppSizes.xs,
          ),
          color: AppColors.primary,
          child: Text(AppConstants.sections[i].full.toUpperCase(),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: AppSizes.fontSizeCaptionSm)),
        ),
      );

  Widget _kv(List<List<String>> pairs) => Table(
        columnWidths: const {0: FlexColumnWidth(4), 1: FlexColumnWidth(5)},
        border: const TableBorder(horizontalInside: BorderSide(color: AppColors.border), bottom: BorderSide(color: AppColors.border)),
        children: [
          for (final p in pairs)
            TableRow(children: [
              Padding(padding: const EdgeInsets.symmetric(vertical: AppSizes.xs, horizontal: AppSizes.xs), child: Text(p[0], style: const TextStyle(fontSize: AppSizes.fontSizeXxs, color: AppColors.textSecondary))),
              Padding(padding: const EdgeInsets.symmetric(vertical: AppSizes.xs, horizontal: AppSizes.xs), child: Text(p[1].trim().isEmpty ? '—' : p[1], style: const TextStyle(fontSize: AppSizes.fontSizeCaptionSm))),
            ]),
        ],
      );

  String _d(DateTime? d) => DateTimeUtils.formatDate(d);
  String _t(String s) => s.trim().isEmpty ? '—' : s;

  // ---- pages --------------------------------------------------------------------------

  Widget _page1(AuditModel a) {
    final s = a.site;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _h(0),
      _kv([
        ['Date of monitoring', _d(s.monitoringDate)],
        ['Report No.', s.reportNo],
        ['Site ID (BMC inventory)', s.siteId],
        ['Ward / Zone', s.ward],
        ['Developer / Contractor', s.developer],
        ['Project name', s.projectName],
        ['Site address', s.address],
        ['Site contact name', s.contactName],
        ['Site contact mobile', s.contactMobile],
        ['Project cost category', AppConstants.costCategories[s.costCategory] ?? ''],
        ['Monitor vendor', s.monitorVendor],
        ['Make / Model', s.makeModel],
        ['Device ID (BMC Central Server)', s.deviceId],
        ['Registered GPS (lat, long)', '${_t(s.regLat)}, ${_t(s.regLng)}'],
        ['Observed GPS at audit (lat, long)', '${_t(s.obsLat)}, ${_t(s.obsLng)}'],
        ['Weather at start', s.weather],
        ['Construction site status', s.siteStatus],
        ['Sensor-based Equipment', s.sensorStatus],
        ['Beta Attenuated Monitor', s.bamStatus],
        ['Audit type', s.auditType],
        ['Monitoring window (From / To)', '${DateTimeUtils.displayTime(s.windowFrom)} / ${DateTimeUtils.displayTime(s.windowTo)}'],
        ['Van number', s.vanNumber],
        ['Name of Team Member 1', s.teamMember1],
        ['Name of Team Member 2', s.teamMember2],
        ['Ref. inlet to sensor/BAM INLET distance (m)', s.inletDistance],
        ['Height of the sensor-based inlet from ground', s.sensorInletHeight],
        ['Height of the BAM inlet from ground', s.bamInletHeight],
      ]),
    ]);
  }

  Widget _page2(AuditModel a) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _h(1),
      Text(AppConstants.complianceTitle, style: const TextStyle(fontSize: AppSizes.fontSizeCaptionSm, fontWeight: FontWeight.w600)),
      const SizedBox(height: AppSizes.xsSm),
      FormTable(
        headers: const ['#', 'Check', 'Clause', 'Yes / No', 'Photo No.', 'Remark'],
        widths: const [40, 230, 90, 70, 70, 140],
        rows: [
          for (final c in a.compliance)
            [
              CellText(c.code, bold: true),
              CellText(c.text),
              CellText(c.clause),
              CellText(c.answerYes == null ? '—' : (c.answerYes! ? 'Yes' : 'No'),
                  bold: c.isDeficiency, color: c.isDeficiency ? AppColors.error : null),
              CellText(_t(c.photoNo)),
              CellText(_t(c.remark)),
            ],
        ],
      ),
      const SizedBox(height: AppSizes.xsSm),
      Text('Deficiencies: ${a.deficiencyCount}   |   Unanswered: ${a.unansweredChecks}',
          style: const TextStyle(fontSize: AppSizes.fontSizeCaptionSm, fontWeight: FontWeight.w700)),
      if (a.compliancePhoto?.path != null && a.compliancePhoto!.path!.isNotEmpty) ...[
        const SizedBox(height: AppSizes.cardRadiusSm),
        const Text('Supporting Photograph:', style: TextStyle(fontSize: AppSizes.fontSizeCaptionSm, fontWeight: FontWeight.w700)),
        const SizedBox(height: AppSizes.xsSm),
        ImagePreviewWidget(
          path: a.compliancePhoto!.path,
          height: AppSizes.imgXl + AppSizes.mdLg,
          fit: BoxFit.contain,
          placeholderText: 'No image',
        ),
      ],
    ]);
  }

  Widget _page3(AuditModel a, ValidationService v) {
    final rows = a.hourly.take(a.site.hourCount).toList();
    String f(double? d) => v.fmt(d);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _h(2),
      FormTable(
        headers: const ['Hour', 'Time slot', 'Sensor PM10', 'BAM PM10', 'Dev. PM10 (%)', 'Sensor PM2.5', 'BAM PM2.5', 'Dev. PM2.5 (%)', 'Temp (°C)', 'RH (%)', 'WS (m/s)', 'WD (from)', 'Site activity / remarks'],
        widths: const [44, 96, 74, 70, 80, 80, 74, 86, 66, 56, 62, 66, 150],
        highlightLast: true,
        rows: [
          for (final r in rows)
            [
              CellText('${r.hour}'),
              CellText(_t(r.timeSlot)),
              CellText(r.invalid ? 'INV' : _t(r.sensorPm10)),
              CellText(r.invalid ? 'INV' : _t(r.bamPm10)),
              CellText(r.invalid ? 'INV' : f(v.deviation(r.sensorPm10, r.bamPm10))),
              CellText(r.invalid ? 'INV' : _t(r.sensorPm25)),
              CellText(r.invalid ? 'INV' : _t(r.bamPm25)),
              CellText(r.invalid ? 'INV' : f(v.deviation(r.sensorPm25, r.bamPm25))),
              CellText(_t(r.temperature)),
              CellText(_t(r.rh)),
              CellText(_t(r.ws)),
              CellText(_t(r.wd)),
              CellText(_t(r.remarks)),
            ],
          [
            const CellText('Avg', bold: true),
            const CellText('Average'),
            CellText(f(v.average(a, (r) => r.sensorPm10))),
            CellText(f(v.average(a, (r) => r.bamPm10))),
            CellText(f(v.averageDeviation(a, pm10: true))),
            CellText(f(v.average(a, (r) => r.sensorPm25))),
            CellText(f(v.average(a, (r) => r.bamPm25))),
            CellText(f(v.averageDeviation(a, pm10: false))),
            CellText(f(v.average(a, (r) => r.temperature))),
            CellText(f(v.average(a, (r) => r.rh))),
            CellText(f(v.average(a, (r) => r.ws))),
            const CellText('—'),
            const CellText('—'),
          ],
        ],
      ),
      const SizedBox(height: AppSizes.sm),
      const Text(AppConstants.hourlyInstructions, style: TextStyle(fontSize: AppSizes.fontSizeXxs, color: AppColors.textSecondary)),
    ]);
  }

  Widget _page4(AuditModel a) {
    final g = a.gravimetric;
    final f = a.statistical;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _h(3),
      if (!a.site.is8h)
        const Text('Not Applicable (4-h BAM only audit).', style: TextStyle(fontSize: AppSizes.fontSizeCaptionSm, fontWeight: FontWeight.w600))
      else ...[
        FormTable(
          headers: const ['Parameter', 'Sensor 8-h avg', 'BAM 8-h avg', 'Gravimetric 8-h', 'Sensor vs grav. (%)', 'BAM vs grav. (%)'],
          widths: const [100, 96, 96, 106, 120, 110],
          rows: [
            for (final r in g.rows)
              [CellText(r.parameter, bold: true), CellText(_t(r.sensorAvg)), CellText(_t(r.bamAvg)), CellText(_t(r.gravimetric)), CellText(_t(r.sensorVsGravPct)), CellText(_t(r.bamVsGravPct))],
          ],
        ),
        const SizedBox(height: AppSizes.xsSm),
        _kv([
          ['NABL report number', g.nablReportNo],
          ['Results entered', g.resultsEntered ? 'Yes' : 'No'],
          ['PROVISIONAL – gravimetric awaited', g.provisional ? 'Yes' : 'No'],
          ['Not applicable (BAM-only)', g.notApplicable ? 'Yes' : 'No'],
        ]),
      ],
      _h(4),
      FormTable(
        headers: const ['Statistic', 'PM10', 'PM2.5', 'Criterion'],
        widths: const [200, 80, 80, 150],
        rows: [
          [const CellText('Valid paired hours (n)'), CellText(_t(f.nPm10)), CellText(_t(f.nPm25)), const CellText('≥75% of hours (3/4 or 6/8)')],
          [const CellText('Coefficient of determination (R²)'), CellText(_t(f.r2Pm10)), CellText(_t(f.r2Pm25)), const CellText('> 0.70')],
          [const CellText('Mean bias, sensor − BAM (µg/m³)'), CellText(_t(f.biasPm10)), CellText(_t(f.biasPm25)), const CellText('Report')],
          [const CellText('RMSE (µg/m³)'), CellText(_t(f.rmsePm10)), CellText(_t(f.rmsePm25)), const CellText('Report')],
        ],
      ),
      const SizedBox(height: AppSizes.xsSm),
      const Text(AppConstants.rmseNote, style: TextStyle(fontSize: AppSizes.fontSizeXxs, color: AppColors.textSecondary)),
    ]);
  }

  Widget _page5(AuditModel a) {
    final o = a.observation;
    final con = a.conclusion;
    final sel = con.selected;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _h(5),
      _kv([
        ['Construction activities during monitoring', o.activities],
        ['Dust control measures observed', o.dustControls.join(', ')],
        ['Interruptions (power, rain, access) with time', o.interruptions],
        ['Photographs taken (numbers)', o.photoNumbers],
        ['Raw data file name', o.rawDataFile],
        ['Any other observation', o.other],
      ]),
      if (o.attachments.any((att) => !att.isPlaceholder && att.path != null && att.path!.isNotEmpty)) ...[
        const SizedBox(height: AppSizes.cardRadiusSm),
        const Text('Attached Photographs:', style: TextStyle(fontSize: AppSizes.fontSizeCaptionSm, fontWeight: FontWeight.w700)),
        const SizedBox(height: AppSizes.xsSm),
        for (final att in o.attachments)
          if (!att.isPlaceholder && att.path != null && att.path!.isNotEmpty) ...[
            Text(att.label, style: const TextStyle(fontSize: AppSizes.fontSizeXxs, fontWeight: FontWeight.w600)),
            const SizedBox(height: AppSizes.xs),
            ImagePreviewWidget(
              path: att.path,
              height: AppSizes.imgXl + AppSizes.mdLg,
              fit: BoxFit.contain,
              placeholderText: 'No image',
            ),
            const SizedBox(height: AppSizes.sm),
          ],
      ],
      _h(6),
      Text(
        sel ?? 'Conclusion not selected.',
        style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: AppSizes.fontSizeXs,
          color: sel == null
              ? AppColors.textPrimary
              : SectionGConclusion.colorForOption(sel),
        ),
      ),
      if (sel != null && AppConstants.conclusionTemplates.containsKey(sel))
        Padding(
          padding: const EdgeInsets.only(top: AppSizes.xs),
          child: Text(SectionGConclusion.render(sel, con.values[sel] ?? {}), style: const TextStyle(fontSize: AppSizes.fontSizeCaptionSm, height: 1.4)),
        ),
      const SizedBox(height: AppSizes.sm),
      Text('Recheck recommended: ${_t(con.recheck)}', style: const TextStyle(fontSize: AppSizes.fontSizeCaptionSm)),
      const SizedBox(height: AppSizes.xs),
      const Text('Corrective action required', style: TextStyle(fontSize: AppSizes.fontSizeCaptionSm, fontWeight: FontWeight.w700)),
      for (final i in [...AppConstants.correctiveA, ...AppConstants.correctiveB])
        if (con.corrective.contains(i[0]))
          Text('☑ ${i[1]}${i[0] == 'b5' && con.otherCorrective.isNotEmpty ? ' ${con.otherCorrective}' : ''}', style: const TextStyle(fontSize: AppSizes.fontSizeXxs)),
      if (con.corrective.isEmpty) const Text('None selected.', style: TextStyle(fontSize: AppSizes.fontSizeXxs)),
      const SizedBox(height: AppSizes.xsSm),
      for (final r in AppConstants.classificationRules) Text('• $r', style: const TextStyle(fontSize: AppSizes.fontSizeXxs)),
    ]);
  }
}
