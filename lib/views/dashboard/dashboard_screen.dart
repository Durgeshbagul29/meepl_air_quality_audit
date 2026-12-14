import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/audit_sync_controller.dart';
import 'package:meepl_air_quality_audit/controllers/dashboard_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/common/widgets/system_ui/app_system_ui_overlay.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/empty_state_widget.dart';
import 'package:meepl_air_quality_audit/views/dashboard/widgets/dashboard_header.dart';
import 'package:meepl_air_quality_audit/views/dashboard/widgets/quick_action_card.dart';
import 'package:meepl_air_quality_audit/views/dashboard/widgets/recent_audit_card.dart';
import 'package:meepl_air_quality_audit/views/dashboard/widgets/statistics_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dash = Get.find<DashboardController>();
    final audits = Get.find<AuditController>();
    final nav = Get.find<NavigationController>();
    final palette = AppColors.of(context);
    return AppSystemUiOverlay(
      statusBarIconBrightness: Brightness.light,
      child: Column(
        children: [
          const DashboardHeader(),
          Expanded(
            child: Obx(() {
              audits.version.value; // rebuild when records change
              final st = dash.stats;
              final recent = dash.recent;
              return ListView(
                padding: EdgeInsets.zero,
                children: [
                  SafeArea(
                    top: false,
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSizes.md),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Text('Overview', style: AppTextStyles.h2),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => Get.toNamed(RouteNames.auditReport, arguments: 'all'),
                    icon: const Icon(Iconsax.chart_2, size: AppSizes.iconSm),
                    label: const Text('Report'),
                  ),
                ]),
                const SizedBox(height: AppSizes.cardRadiusSm),
                _DashboardCardGrid(
                  children: [
                    StatisticsCard(
                      label: 'Total Audits',
                      value: st.total,
                      icon: Iconsax.clipboard_text,
                      color: palette.primary,
                      onTap: () => Get.toNamed(RouteNames.auditReport, arguments: 'all'),
                    ),
                    StatisticsCard(
                      label: 'Completed Audits',
                      value: st.completed,
                      icon: Iconsax.clipboard_tick,
                      color: AppColors.success,
                      onTap: () => Get.toNamed(RouteNames.auditReport, arguments: 'completed'),
                    ),
                    StatisticsCard(
                      label: 'Draft Audits',
                      value: st.draft,
                      icon: Iconsax.note_2,
                      color: AppColors.textSecondary,
                      onTap: () => Get.toNamed(RouteNames.auditReport, arguments: 'draft'),
                    ),
                    StatisticsCard(
                      label: 'Pending Audits',
                      value: st.pending,
                      icon: Iconsax.clock,
                      color: AppColors.warning,
                      onTap: () => Get.toNamed(RouteNames.auditReport, arguments: 'pending'),
                    ),
                  ],
                ),
                const SizedBox(height: AppSizes.mdLg),
                Text('Quick actions', style: AppTextStyles.h2),
                const SizedBox(height: AppSizes.cardRadiusSm),
                _DashboardCardGrid(
                  children: [
                    QuickActionCard(
                      label: 'Create New Audit',
                      subtitle: 'Start field inspection',
                      icon: Iconsax.note_add,
                      color: palette.primary,
                      onTap: audits.createNewAudit,
                    ),
                    QuickActionCard(
                      label: 'View All Audits',
                      subtitle: 'Browse & filter records',
                      icon: Iconsax.task_square,
                      color: AppColors.info,
                      onTap: () {
                        audits.clearFilters();
                        nav.goToAudits();
                      },
                    ),
                    QuickActionCard(
                      label: 'Continue Draft',
                      subtitle: 'Resume saved work',
                      icon: Iconsax.play_circle,
                      color: AppColors.warning,
                      onTap: () => Get.toNamed(RouteNames.draftAudits),
                    ),
                    QuickActionCard(
                      label: 'Completed Reports',
                      subtitle: 'Review & export PDFs',
                      icon: Iconsax.document_text,
                      color: AppColors.success,
                      onTap: audits.showCompleted,
                    ),
                  ],
                ),
                const SizedBox(height: AppSizes.mdLg),
                Row(children: [
                  Text('Recent audits', style: AppTextStyles.h2),
                  const Spacer(),
                  TextButton(onPressed: nav.goToAudits, child: const Text('See all')),
                ]),
                if (recent.isEmpty)
                  const EmptyStateWidget(title: 'No audits yet', message: 'Create your first audit to get started.')
                else
                  for (final a in recent)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSizes.smMd),
                      child: RecentAuditCard(audit: a, progress: audits.progressOf(a), onTap: () => audits.openDetails(a)),
                    ),
                const SizedBox(height: AppSizes.sm),
                Obx(() {
                  final sync = Get.isRegistered<AuditSyncController>()
                      ? Get.find<AuditSyncController>()
                      : null;
                  final statusText = sync == null
                      ? 'Offline-first local storage active.'
                      : (sync.isOnline.value
                          ? (sync.isSyncing.value
                              ? 'Online • Syncing pending changes...'
                              : 'Online • ${sync.pendingCount.value} pending sync item(s)')
                          : 'Offline • Changes saved locally in SQLite');
                  return Text(
                    statusText,
                    style: const TextStyle(
                      fontSize: AppSizes.fontSizeCaptionSm,
                      color: AppColors.textSecondary,
                    ),
                  );
                }),
                      ]),
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}

/// Responsive 2-column (mobile) / 4-column (tablet+) grid with equal-height rows.
class _DashboardCardGrid extends StatelessWidget {
  const _DashboardCardGrid({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth >= 700 ? 4 : 2;
        const gap = AppSizes.smMd;
        final rows = <Widget>[];

        for (var i = 0; i < children.length; i += cols) {
          if (i > 0) rows.add(const SizedBox(height: gap));
          final rowItems = <Widget>[];
          for (var j = 0; j < cols; j++) {
            if (j > 0) rowItems.add(const SizedBox(width: gap));
            final idx = i + j;
            rowItems.add(
              Expanded(
                child: idx < children.length ? children[idx] : const SizedBox.shrink(),
              ),
            );
          }
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: rowItems,
              ),
            ),
          );
        }

        return Column(children: rows);
      },
    );
  }
}
