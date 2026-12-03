import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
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
                      padding: const EdgeInsets.all(16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Text('Overview', style: AppTextStyles.h2),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => Get.toNamed(RouteNames.auditReport, arguments: 'all'),
                    icon: const Icon(Iconsax.chart_2, size: 16),
                    label: const Text('Report'),
                  ),
                ]),
                const SizedBox(height: 6),
                LayoutBuilder(builder: (context, c) {
                  final cols = c.maxWidth >= 700 ? 4 : 2;
                  const gap = 12.0;
                  final w = (c.maxWidth - gap * (cols - 1)) / cols;
                  Widget box(Widget child) => SizedBox(width: w, child: child);
                  return Wrap(spacing: gap, runSpacing: gap, children: [
                    box(StatisticsCard(label: 'Total Audits', value: st.total, icon: Iconsax.clipboard_text, color: palette.primary, onTap: () => Get.toNamed(RouteNames.auditReport, arguments: 'all'))),
                    box(StatisticsCard(label: 'Completed Audits', value: st.completed, icon: Iconsax.clipboard_tick, color: AppColors.successLight, onTap: () => Get.toNamed(RouteNames.auditReport, arguments: 'completed'))),
                    box(StatisticsCard(label: 'Draft Audits', value: st.draft, icon: Iconsax.note_2, color: AppColors.textSecondary, onTap: () => Get.toNamed(RouteNames.auditReport, arguments: 'draft'))),
                    box(StatisticsCard(label: 'Pending Audits', value: st.pending, icon: Iconsax.clock, color: AppColors.warning, onTap: () => Get.toNamed(RouteNames.auditReport, arguments: 'pending'))),
                  ]);
                }),
                const SizedBox(height: 22),
                Text('Quick actions', style: AppTextStyles.h2),
                const SizedBox(height: 10),
                LayoutBuilder(builder: (context, c) {
                  final cols = c.maxWidth >= 700 ? 4 : 2;
                  const gap = 12.0;
                  final w = (c.maxWidth - gap * (cols - 1)) / cols;
                  Widget box(Widget child) => SizedBox(width: w, child: child);
                  return Wrap(spacing: gap, runSpacing: gap, children: [
                    box(QuickActionCard(label: 'Create New Audit', icon: Iconsax.note_add, onTap: audits.createNewAudit)),
                    box(QuickActionCard(label: 'View All Audits', icon: Iconsax.task_square, onTap: () {
                      audits.clearFilters();
                      nav.goToAudits();
                    })),
                    box(QuickActionCard(label: 'Continue Draft', icon: Iconsax.play_circle, onTap: () => Get.toNamed(RouteNames.draftAudits))),
                    box(QuickActionCard(label: 'Completed Reports', icon: Iconsax.document_text, onTap: audits.showCompleted)),
                  ]);
                }),
                const SizedBox(height: 22),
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
                      padding: const EdgeInsets.only(bottom: 12),
                      child: RecentAuditCard(audit: a, progress: audits.progressOf(a), onTap: () => audits.openDetails(a)),
                    ),
                const SizedBox(height: 8),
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
                    style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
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
