import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/empty_state_widget.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/views/audits/widgets/report_charts.dart';
import 'package:meepl_air_quality_audit/views/audits/widgets/report_kpi_grid.dart';
import 'package:meepl_air_quality_audit/views/audits/widgets/report_scope_filter_bar.dart';
import 'package:meepl_air_quality_audit/views/audits/widgets/report_section_card.dart';

/// Graphical analytics & report screen for Overview cards.
/// Displays Donut/Pie, Bar, Line trend, and Ward distribution charts.
class AuditReportScreen extends StatefulWidget {
  const AuditReportScreen({super.key});

  @override
  State<AuditReportScreen> createState() => _AuditReportScreenState();
}

class _AuditReportScreenState extends State<AuditReportScreen> {
  static const List<String> _scopes = ['all', 'completed', 'draft', 'pending'];
  static const Map<String, String> _scopeLabels = {
    'all': 'All Audits',
    'completed': 'Completed',
    'draft': 'Drafts',
    'pending': 'Pending',
  };

  late String _scope;

  @override
  void initState() {
    super.initState();
    final arg = Get.arguments;
    _scope = (arg is String && _scopes.contains(arg)) ? arg : 'all';
  }

  List<AuditModel> _filterByScope(List<AuditModel> all) {
    switch (_scope) {
      case 'completed':
        return all
            .where((a) =>
                a.status == AppConstants.stCompleted ||
                a.status == AppConstants.stSubmitted)
            .toList();
      case 'draft':
        return all.where((a) => a.status == AppConstants.stDraft).toList();
      case 'pending':
        return all.where((a) => a.status == AppConstants.stInProgress).toList();
      default:
        return all;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AuditController>();
    final palette = AppColors.of(context);

    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(
        leading: AppBackButton.maybeFor(context),
        title: const Text('Audit Reports & Analytics'),
      ),
      body: SafeArea(
        top: false,
        child: Obx(() {
          ctrl.version.value;
          final allAudits = ctrl.audits.toList();
          final scoped = _filterByScope(allAudits);

          return Column(
            children: [
              ReportScopeFilterBar(
                scopes: _scopes,
                scopeLabels: _scopeLabels,
                selectedScope: _scope,
                onSelected: (s) => setState(() => _scope = s),
              ),
              const Divider(height: 1),
              Expanded(
                child: scoped.isEmpty
                    ? EmptyStateWidget(
                        title: 'No ${_scopeLabels[_scope]} data',
                        message:
                            'Create or update audits to view graphical analytics for this category.',
                        icon: Iconsax.chart_2,
                      )
                    : ListView(
                        key: ValueKey('report_$_scope'),
                        physics: const BouncingScrollPhysics(
                          parent: AlwaysScrollableScrollPhysics(),
                        ),
                        cacheExtent: 600,
                        padding: const EdgeInsets.all(AppSizes.md),
                        children: [
                          ReportKpiGrid(audits: scoped, ctrl: ctrl),
                          const SizedBox(height: AppSizes.md),
                          ReportSectionCard(
                            title: 'Audit Status Distribution',
                            subtitle:
                                'Pie / Donut breakdown across workflow stages',
                            icon: Iconsax.chart_1,
                            child: ReportDonutChart(
                              centerValue: '${scoped.length}',
                              centerLabel: _scopeLabels[_scope]!,
                              slices: _statusSlices(scoped, palette),
                            ),
                          ),
                          const SizedBox(height: AppSizes.md),
                          ReportSectionCard(
                            title: 'Audit Types Breakdown',
                            subtitle:
                                '4-h BAM vs 8-h BAM + RDS + FPS vs Recheck',
                            icon: Iconsax.diagram,
                            child: ReportBarChart(
                              groups: _auditTypeGroups(scoped),
                              primaryColor: palette.primary,
                              primaryLabel: 'Audits Count',
                              height: AppSizes.imgXl + AppSizes.mdLg,
                            ),
                          ),
                          const SizedBox(height: AppSizes.md),
                          ReportSectionCard(
                            title: 'PM10 & PM2.5 Average Comparison',
                            subtitle:
                                'Sensor vs BAM mean concentration (µg/m³)',
                            icon: Iconsax.activity,
                            child: ReportBarChart(
                              groups: _pmComparisonGroups(scoped),
                              primaryColor: palette.primary,
                              primaryLabel: 'Sensor Avg',
                              secondaryColor: AppColors.warning,
                              secondaryLabel: 'BAM Reference Avg',
                              height: AppSizes.imgXXl - AppSizes.cardRadiusSm,
                            ),
                          ),
                          const SizedBox(height: AppSizes.md),
                          ReportSectionCard(
                            title: 'Hourly PM Trend (H1 – H8)',
                            subtitle:
                                'Mean hourly PM10 & PM2.5 readings across valid hours',
                            icon: Iconsax.trend_up,
                            child: _buildHourlyLineChart(scoped, palette),
                          ),
                          const SizedBox(height: AppSizes.md),
                          ReportSectionCard(
                            title: 'Compliance & Conclusion Summary',
                            subtitle:
                                'Final classification & ward-wise activity',
                            icon: Iconsax.shield_tick,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ReportDonutChart(
                                  centerValue: '${_compliantCount(scoped)}',
                                  centerLabel: 'Compliant',
                                  slices: _conclusionSlices(scoped, palette),
                                ),
                                const SizedBox(height: AppSizes.mdLg),
                                Text(
                                  'Top Wards / Zones',
                                  style: AppTextStyles.h3,
                                ),
                                const SizedBox(height: AppSizes.cardRadiusSm),
                                ReportHorizontalBars(
                                  items: _wardBars(scoped, palette),
                                  suffix: ' audits',
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: AppSizes.mdLg),
                        ],
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }

  List<ChartSlice> _statusSlices(
    List<AuditModel> list,
    AppThemePalette palette,
  ) {
    final completed =
        list.where((a) => a.status == AppConstants.stCompleted).length;
    final submitted =
        list.where((a) => a.status == AppConstants.stSubmitted).length;
    final inProgress =
        list.where((a) => a.status == AppConstants.stInProgress).length;
    final draft = list.where((a) => a.status == AppConstants.stDraft).length;

    return [
      ChartSlice(
        label: 'Completed',
        value: completed.toDouble(),
        color: AppColors.successLight,
      ),
      ChartSlice(
        label: 'Submitted',
        value: submitted.toDouble(),
        color: palette.primary,
      ),
      ChartSlice(
        label: 'In Progress',
        value: inProgress.toDouble(),
        color: AppColors.warning,
      ),
      ChartSlice(
        label: 'Draft',
        value: draft.toDouble(),
        color: AppColors.textSecondary,
      ),
    ].where((s) => s.value > 0).toList();
  }

  List<BarGroupData> _auditTypeGroups(List<AuditModel> list) {
    final c4h = list.where((a) => a.site.auditType == AppConstants.type4h).length;
    final c8h = list.where((a) => a.site.auditType == AppConstants.type8h).length;
    final cRecheck =
        list.where((a) => a.site.auditType == AppConstants.typeRecheck).length;
    final other = list.length - c4h - c8h - cRecheck;

    return [
      BarGroupData(label: '4-h BAM', primaryValue: c4h.toDouble()),
      BarGroupData(label: '8-h Full', primaryValue: c8h.toDouble()),
      BarGroupData(label: 'Recheck', primaryValue: cRecheck.toDouble()),
      if (other > 0) BarGroupData(label: 'Unset', primaryValue: other.toDouble()),
    ];
  }

  List<BarGroupData> _pmComparisonGroups(List<AuditModel> list) {
    double s10Sum = 0, b10Sum = 0, s25Sum = 0, b25Sum = 0;
    int c10 = 0, c25 = 0;

    for (final a in list) {
      for (final h in a.hourly) {
        if (h.invalid) continue;
        final s10 = double.tryParse(h.sensorPm10.trim());
        final b10 = double.tryParse(h.bamPm10.trim());
        if (s10 != null && b10 != null) {
          s10Sum += s10;
          b10Sum += b10;
          c10++;
        }
        final s25 = double.tryParse(h.sensorPm25.trim());
        final b25 = double.tryParse(h.bamPm25.trim());
        if (s25 != null && b25 != null) {
          s25Sum += s25;
          b25Sum += b25;
          c25++;
        }
      }
    }

    if (c10 == 0 && c25 == 0) return const [];

    return [
      BarGroupData(
        label: 'PM10 (µg/m³)',
        primaryValue: c10 == 0 ? 0 : s10Sum / c10,
        secondaryValue: c10 == 0 ? 0 : b10Sum / c10,
      ),
      BarGroupData(
        label: 'PM2.5 (µg/m³)',
        primaryValue: c25 == 0 ? 0 : s25Sum / c25,
        secondaryValue: c25 == 0 ? 0 : b25Sum / c25,
      ),
    ];
  }

  Widget _buildHourlyLineChart(List<AuditModel> list, AppThemePalette palette) {
    final labels = <String>[];
    final pm10 = <double>[];
    final pm25 = <double>[];

    for (var hr = 1; hr <= 8; hr++) {
      double sum10 = 0, sum25 = 0;
      int cnt10 = 0, cnt25 = 0;
      for (final a in list) {
        if (a.hourly.length < hr) continue;
        final row = a.hourly[hr - 1];
        if (row.invalid) continue;
        final v10 = double.tryParse(row.sensorPm10.trim());
        final v25 = double.tryParse(row.sensorPm25.trim());
        if (v10 != null) {
          sum10 += v10;
          cnt10++;
        }
        if (v25 != null) {
          sum25 += v25;
          cnt25++;
        }
      }
      if (cnt10 > 0 || cnt25 > 0) {
        labels.add('H$hr');
        pm10.add(cnt10 > 0 ? sum10 / cnt10 : 0);
        pm25.add(cnt25 > 0 ? sum25 / cnt25 : 0);
      }
    }

    return ReportLineChart(
      labels: labels,
      seriesA: pm10,
      seriesB: pm25,
      labelA: 'Sensor PM10 (µg/m³)',
      labelB: 'Sensor PM2.5 (µg/m³)',
      colorA: palette.primary,
      colorB: AppColors.success,
    );
  }

  int _compliantCount(List<AuditModel> list) =>
      list.where((a) => a.conclusion.selected == AppConstants.cCompliant).length;

  List<ChartSlice> _conclusionSlices(
    List<AuditModel> list,
    AppThemePalette palette,
  ) {
    final compliant =
        list.where((a) => a.conclusion.selected == AppConstants.cCompliant).length;
    final nonCompliant = list
        .where((a) => a.conclusion.selected == AppConstants.cNonCompliant)
        .length;
    final provisional = list
        .where((a) => a.conclusion.selected == AppConstants.cProvisional)
        .length;
    final other = list.length - compliant - nonCompliant - provisional;

    return [
      ChartSlice(
        label: 'Compliant',
        value: compliant.toDouble(),
        color: AppColors.success,
      ),
      ChartSlice(
        label: 'Non-Compliant',
        value: nonCompliant.toDouble(),
        color: AppColors.error,
      ),
      ChartSlice(
        label: 'Provisional',
        value: provisional.toDouble(),
        color: AppColors.warning,
      ),
      ChartSlice(
        label: 'Pending / Other',
        value: other.toDouble(),
        color: palette.secondary,
      ),
    ].where((s) => s.value > 0).toList();
  }

  List<ChartSlice> _wardBars(List<AuditModel> list, AppThemePalette palette) {
    final counts = <String, int>{};
    for (final a in list) {
      final w = a.site.ward.trim().isEmpty ? 'Unspecified' : 'Ward ${a.site.ward}';
      counts[w] = (counts[w] ?? 0) + 1;
    }
    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final colors = [
      palette.primary,
      AppColors.success,
      AppColors.warning,
      palette.secondary,
      AppColors.info,
    ];
    return [
      for (var i = 0; i < sorted.length && i < 5; i++)
        ChartSlice(
          label: sorted[i].key,
          value: sorted[i].value.toDouble(),
          color: colors[i % colors.length],
        ),
    ];
  }
}
