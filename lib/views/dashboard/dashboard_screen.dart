import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/dashboard_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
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
      child: Obx(() {
        audits.version.value; // rebuild when records change
        final st = dash.stats;
        final recent = dash.recent;
        return ListView(padding: EdgeInsets.zero, children: [
          const DashboardHeader(),
          SafeArea(
            top: false,
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Overview', style: AppTextStyles.h2),
                const SizedBox(height: 10),
                LayoutBuilder(builder: (context, c) {
                  final cols = c.maxWidth >= 700 ? 4 : 2;
                  const gap = 12.0;
                  final w = (c.maxWidth - gap * (cols - 1)) / cols;
                  Widget box(Widget child) => SizedBox(width: w, child: child);
                  return Wrap(spacing: gap, runSpacing: gap, children: [
                    box(StatisticsCard(label: 'Total Audits', value: st.total, icon: Icons.assignment_outlined, color: palette.primary)),
                    box(StatisticsCard(label: 'Completed Audits', value: st.completed, icon: Icons.task_alt, color: AppColors.success)),
                    box(StatisticsCard(label: 'Draft Audits', value: st.draft, icon: Icons.edit_note, color: AppColors.textSecondary)),
                    box(StatisticsCard(label: 'Pending Audits', value: st.pending, icon: Icons.pending_actions, color: AppColors.warning)),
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
                    box(QuickActionCard(label: 'Create New Audit', icon: Icons.add_chart, onTap: audits.createNewAudit)),
                    box(QuickActionCard(label: 'View All Audits', icon: Icons.list_alt, onTap: () {
                      audits.clearFilters();
                      nav.goToAudits();
                    })),
                    box(QuickActionCard(label: 'Continue Draft', icon: Icons.play_circle_outline, onTap: audits.continueLatestDraft)),
                    box(QuickActionCard(label: 'Completed Reports', icon: Icons.assignment_turned_in_outlined, onTap: audits.showCompleted)),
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
                const Text('All records shown are sample data held in memory for this session.',
                    style: TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
              ]),
            ),
          ),
        ]);
      }),
    );
  }
}
