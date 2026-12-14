import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/controllers/audit_sync_controller.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/sync_status_badge.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_scope.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_a_site_details.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_b_reference_instruments.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_c_compliance_checks.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_d_hourly_comparison.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_e_gravimetric_comparison.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_f_statistical_summary.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_g_meteorological_summary.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_h_site_observations.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_i_conclusion.dart';
import 'package:meepl_air_quality_audit/views/forms/sections/section_j_signoff.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_navigation_bar.dart';

/// Step-based Format D-01 form hosting sections A–J.
class DailyDatasheetScreen extends StatefulWidget {
  const DailyDatasheetScreen({super.key});

  @override
  State<DailyDatasheetScreen> createState() => _DailyDatasheetScreenState();
}

class _DailyDatasheetScreenState extends State<DailyDatasheetScreen> {
  final DailyDatasheetController c = Get.find<DailyDatasheetController>();
  late final bool _fromMainMenu;

  static const List<Widget> _sections = [
    SectionASiteDetails(),
    SectionBReferenceInstruments(),
    SectionCComplianceChecks(),
    SectionDHourlyComparison(),
    SectionEGravimetricComparison(),
    SectionFStatisticalSummary(),
    SectionGMeteorologicalSummary(),
    SectionHSiteObservations(),
    SectionIConclusion(),
    SectionJSignoff(),
  ];

  @override
  void initState() {
    super.initState();
    final args = Get.arguments;
    _fromMainMenu = args is Map && args['fromMainMenu'] == true;
    c.resetToFirstSection();
  }

  @override
  void dispose() {
    // Edits are kept as an in-memory draft; deferred so no state changes during teardown.
    Future.microtask(c.persistOnExit);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!c.hasAudit) {
      return AppBackScope.returnToDashboard(
        enabled: _fromMainMenu,
        child: const Scaffold(body: SizedBox.shrink()),
      );
    }
    return AppBackScope.returnToDashboard(
      enabled: _fromMainMenu,
      child: Scaffold(
      appBar: AppBar(
        leading: AppBackButton.maybeFor(context),
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Daily Site Monitoring Datasheet', style: TextStyle(fontSize: AppSizes.fontSizeMd)),
          Text('${AppConstants.formId} • ${c.audit.site.siteId.isEmpty ? 'New audit' : c.audit.site.siteId}',
              style: const TextStyle(fontSize: AppSizes.fontSizeCaptionSm, color: Colors.white70)),
        ]),
        actions: [
          IconButton(tooltip: 'Save Draft', icon: const Icon(Iconsax.save_2), onPressed: c.saveDraft),
          PopupMenuButton<String>(
            onSelected: _onMenu,
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'review', child: Text('Review audit')),
              PopupMenuItem(value: 'reset', child: Text('Reset form')),
              PopupMenuItem(value: 'discard', child: Text('Discard draft')),
            ],
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(children: [
        GetBuilder<DailyDatasheetController>(id: 'progress', builder: (_) => _ProgressHeader(c: c)),
        Expanded(
          child: Obx(() {
            final i = c.currentSection.value;
            return SingleChildScrollView(
              controller: c.scroll,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(
                AppSizes.md,
                AppSizes.smMd,
                AppSizes.md,
                AppSizes.lg,
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: KeyedSubtree(key: ValueKey('sec_$i'), child: _sections[i]),
              ),
            );
          }),
        ),
      ]),
      ),
      bottomNavigationBar: Obx(() => FormNavigationBar(
            index: c.currentSection.value,
            count: c.sectionCount,
            onPrevious: c.previous,
            onSaveDraft: c.saveDraft,
            onNext: () {
              if (c.currentSection.value == c.sectionCount - 1) {
                Get.toNamed(RouteNames.review);
              } else {
                c.next();
              }
            },
          )),
    ),
    );
  }

  Future<void> _onMenu(String v) async {
    switch (v) {
      case 'review':
        Get.toNamed(RouteNames.review);
        break;
      case 'reset':
        if (await ConfirmationDialog.show(
          title: 'Reset form?',
          message: 'All entered values (and saved signature images) in this audit will be cleared.',
          confirmLabel: 'Reset',
          destructive: true,
        )) {
          c.resetForm();
        }
        break;
      case 'discard':
        if (await ConfirmationDialog.show(
          title: 'Discard draft?',
          message: 'This draft and its local section data will be permanently deleted.',
          confirmLabel: 'Discard',
          destructive: true,
        )) {
          await c.discard();
          Get.back();
        }
        break;
    }
  }
}

class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({required this.c});
  final DailyDatasheetController c;

  @override
  Widget build(BuildContext context) {
    if (!c.hasAudit) return const SizedBox.shrink();
    final cur = c.currentSection.value;
    final info = AppConstants.sections[cur];
    final palette = AppColors.of(context);
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(
        AppSizes.md,
        AppSizes.cardRadiusSm,
        AppSizes.md,
        AppSizes.sm,
      ),
      child: Column(children: [
        Row(children: [
          Expanded(
            child: Text('${info.label} of ${AppConstants.sections.last.letter}  •  ${c.completedCount}/${c.sectionCount} sections complete',
                style: const TextStyle(fontSize: AppSizes.fontSizeXs, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
          ),
          Obx(() {
            final saving = c.isSaving.value;
            final online = Get.isRegistered<AuditSyncController>()
                ? Get.find<AuditSyncController>().isOnline.value
                : true;
            if (saving) {
              return Text(
                'Saving...',
                style: TextStyle(fontSize: AppSizes.fontSizeCaptionSm, fontWeight: FontWeight.w600, color: palette.primary),
              );
            }
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!online)
                  const Padding(
                    padding: EdgeInsets.only(right: AppSizes.xsSm),
                    child: Icon(Iconsax.wifi_square, size: AppSizes.iconXs, color: AppColors.warning),
                  ),
                SyncStatusBadge(c.syncStatus.value, compact: true),
              ],
            );
          }),
          const SizedBox(width: AppSizes.sm),
          Text('${c.percent}%', style: TextStyle(fontWeight: FontWeight.w700, color: palette.primary)),
        ]),
        const SizedBox(height: AppSizes.xsSm),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          child: LinearProgressIndicator(
            value: c.percent / 100,
            minHeight: AppSizes.xsSm,
            backgroundColor: palette.primaryLight,
            color: palette.primary,
          ),
        ),
        const SizedBox(height: AppSizes.sm),
        SizedBox(
          height: AppSizes.xxl,
          child: ListView.separated(
            controller: c.tabScroll,
            scrollDirection: Axis.horizontal,
            itemCount: c.sectionCount,
            separatorBuilder: (_, __) => const SizedBox(width: AppSizes.sm),
            itemBuilder: (_, i) {
              final sel = i == cur;
              final done = c.isComplete(i);
              return InkWell(
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
                onTap: () => c.goTo(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.smMd),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: sel ? palette.primary : (done ? palette.primaryLight : Colors.white),
                    borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
                    border: Border.all(color: sel || done ? palette.primary : AppColors.border),
                  ),
                  child: Row(children: [
                    if (done && !sel)
                      Padding(
                        padding: const EdgeInsets.only(right: AppSizes.xsSm),
                        child: Icon(Iconsax.tick_circle, size: AppSizes.fontSizeSm, color: palette.primary),
                      ),
                    Text(AppConstants.sections[i].letter,
                        style: TextStyle(fontWeight: FontWeight.w700, color: sel ? Colors.white : palette.primaryDark)),
                  ]),
                ),
              );
            },
          ),
        ),
      ]),
    );
  }
}
