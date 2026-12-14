import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/audit_sync_controller.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';
import 'package:meepl_air_quality_audit/common/widgets/appbar/common_app_bar.dart';
import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/inputs/common_text_field.dart';
import 'package:meepl_air_quality_audit/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/empty_state_widget.dart';
import 'package:meepl_air_quality_audit/views/dashboard/widgets/recent_audit_card.dart';
import 'package:meepl_air_quality_audit/views/forms/widgets/form_dropdown.dart';

class AuditListScreen extends StatelessWidget {
  const AuditListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AuditController>();
    final sync = Get.isRegistered<AuditSyncController>()
        ? Get.find<AuditSyncController>()
        : null;
    final palette = AppColors.of(context);
    return Scaffold(
      appBar: CommonAppBar(
        title: 'Audits',
        actions: [
          IconButton(
            tooltip: 'Draft Audits',
            onPressed: () => Get.toNamed(RouteNames.draftAudits),
            icon: const Icon(Iconsax.note_2),
          ),
          if (sync != null)
            Obx(() => IconButton(
                  tooltip: sync.isSyncing.value ? 'Syncing...' : 'Sync Pending',
                  onPressed: sync.isSyncing.value || !sync.isOnline.value
                      ? null
                      : sync.syncPending,
                  icon: Icon(
                    sync.isOnline.value
                        ? Iconsax.refresh
                        : Iconsax.wifi_square,
                  ),
                )),
          Obx(() => IconButton(
                tooltip: 'Filters',
                onPressed: () => _showFilters(context, ctrl),
                icon: Icon(ctrl.hasActiveFilters ? Iconsax.filter5 : Iconsax.filter),
              )),
        ],
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.md,
            AppSizes.smMd,
            AppSizes.md,
            AppSizes.sm,
          ),
          child: CommonTextField(hint: 'Search by Site ID or Project Name', onChanged: (v) => ctrl.query.value = v),
        ),
        SizedBox(
          height: AppSizes.imgSm - AppSizes.xs,
          child: Obx(() => ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
                children: [
                  for (final s in ['', ...AppConstants.statuses])
                    Padding(
                      padding: const EdgeInsets.only(right: AppSizes.sm),
                      child: ChoiceChip(
                        label: Text(s.isEmpty ? 'All' : s),
                        selected: ctrl.filterStatus.value == s,
                        selectedColor: palette.primaryLight,
                        onSelected: (_) => ctrl.filterStatus.value = s,
                      ),
                    ),
                ],
              )),
        ),
        Expanded(
          child: Obx(() {
            ctrl.version.value;
            final list = ctrl.filtered;
            if (list.isEmpty) {
              return EmptyStateWidget(
                title: 'No audits found',
                message: 'Try changing the search or filters, or create a new audit.',
                icon: Iconsax.search_status,
                action: CommonButton(label: 'Clear filters', secondary: true, onPressed: () {
                  ctrl.clearFilters();
                  ctrl.query.value = '';
                }),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(
                AppSizes.md,
                AppSizes.sm,
                AppSizes.md,
                AppSizes.shimmerHeight,
              ),
              itemCount: list.length,
              itemBuilder: (_, i) {
                final a = list[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSizes.smMd),
                  child: RecentAuditCard(
                    audit: a,
                    progress: ctrl.progressOf(a),
                    onTap: () => ctrl.openDetails(a),
                    trailing: _menu(ctrl, a),
                  ),
                );
              },
            );
          }),
        ),
      ]),
      ),
    );
  }

  Widget _menu(AuditController ctrl, AuditModel a) {
    final editLabel = a.status == AppConstants.stDraft
        ? 'Edit Draft'
        : a.status == AppConstants.stInProgress
            ? 'Continue Audit'
            : 'Edit Audit';
    return PopupMenuButton<String>(
      padding: EdgeInsets.zero,
      onSelected: (v) async {
        if (v == 'view') ctrl.openDetails(a);
        if (v == 'edit') ctrl.openForEdit(a);
        if (v == 'delete') {
          final ok = await ConfirmationDialog.show(
            title: 'Delete draft?',
            message: 'This draft will be permanently deleted from local storage.',
            confirmLabel: 'Delete',
            destructive: true,
          );
          if (ok) ctrl.deleteDraft(a);
        }
      },
      itemBuilder: (_) => [
        const PopupMenuItem(value: 'view', child: Text('View Details')),
        PopupMenuItem(value: 'edit', child: Text(editLabel)),
        if (a.status != AppConstants.stSubmitted)
          const PopupMenuItem(value: 'delete', child: Text('Delete Draft')),
      ],
    );
  }

  void _showFilters(BuildContext context, AuditController ctrl) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.borderRadiusPill),
        ),
      ),
      builder: (ctx) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            AppSizes.md,
            AppSizes.md,
            AppSizes.md,
            MediaQuery.of(ctx).viewInsets.bottom + AppSizes.md,
          ),
          child: Obx(() => Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Filter audits', style: AppTextStyles.h2),
              const SizedBox(height: AppSizes.borderRadiusXl),
              FormDropdown(
                label: 'Ward / Zone',
                items: AppConstants.wards,
                value: ctrl.filterWard.value,
                onChanged: (v) => ctrl.filterWard.value = v,
              ),
              const SizedBox(height: AppSizes.smMd),
              FormDropdown(
                label: 'Audit type',
                items: AppConstants.auditTypes,
                value: ctrl.filterType.value,
                onChanged: (v) => ctrl.filterType.value = v,
              ),
              const SizedBox(height: AppSizes.smMd),
              FormDropdown(
                label: 'Status',
                items: AppConstants.statuses,
                value: ctrl.filterStatus.value,
                onChanged: (v) => ctrl.filterStatus.value = v,
              ),
              const SizedBox(height: AppSizes.smMd),
              InkWell(
                borderRadius: BorderRadius.circular(AppSizes.inputFieldRadius),
                onTap: () async {
                  final d = await showDatePicker(
                    context: ctx,
                    initialDate: ctrl.filterDate.value ?? DateTime.now(),
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2035),
                  );
                  if (d != null) ctrl.filterDate.value = d;
                },
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Monitoring date',
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    suffixIcon: Icon(Iconsax.calendar, size: AppSizes.iconSmMd),
                  ),
                  child: Text(ctrl.filterDate.value == null ? 'Any date' : DateTimeUtils.formatDate(ctrl.filterDate.value)),
                ),
              ),
              const SizedBox(height: AppSizes.md),
              Row(children: [
                Expanded(child: CommonButton(label: 'Clear', secondary: true, onPressed: ctrl.clearFilters)),
                const SizedBox(width: AppSizes.cardRadiusSm),
                Expanded(child: CommonButton(label: 'Apply', onPressed: () => Navigator.of(ctx).pop())),
              ]),
            ])),
        ),
      ),
    );
  }
}
