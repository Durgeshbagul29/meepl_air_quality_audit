import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/buttons/common_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/common/widgets/dialogs/confirmation_dialog.dart';
import 'package:meepl_air_quality_audit/common/widgets/navigation/app_back_button.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/empty_state_widget.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/status_badge.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/audit_sync_controller.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

/// Displays locally saved draft / in-progress audits with sync status,
/// completion progress, Continue Editing, and Delete Draft actions.
class DraftAuditsScreen extends StatelessWidget {
  const DraftAuditsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final audits = Get.find<AuditController>();
    final sync = Get.isRegistered<AuditSyncController>()
        ? Get.find<AuditSyncController>()
        : null;
    final palette = AppColors.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: AppBackButton.maybeFor(context),
        title: const Text('Draft Audits'),
        actions: [
          if (sync != null)
            Obx(() {
              final online = sync.isOnline.value;
              final syncing = sync.isSyncing.value;
              return IconButton(
                tooltip: syncing
                    ? 'Syncing drafts...'
                    : (online ? 'Sync Pending Drafts' : 'Offline'),
                onPressed: (!online || syncing) ? null : sync.syncPending,
                icon: syncing
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Icon(online ? Iconsax.refresh : Iconsax.wifi_square),
              );
            }),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: palette.primary,
        foregroundColor: Colors.white,
        onPressed: audits.createNewAudit,
        icon: const Icon(Iconsax.add),
        label: const Text('New Audit'),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            if (sync != null)
              Obx(() => Container(
                    width: double.infinity,
                    color: sync.isOnline.value
                        ? AppColors.tint(AppColors.success, 0.08)
                        : AppColors.tint(AppColors.warning, 0.12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          sync.isOnline.value
                              ? Iconsax.wifi
                              : Iconsax.wifi_square,
                          size: 16,
                          color: sync.isOnline.value
                              ? AppColors.success
                              : AppColors.warning,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            sync.isOnline.value
                                ? (sync.isSyncing.value
                                    ? 'Synchronizing pending drafts...'
                                    : 'Online • ${sync.pendingCount.value} pending sync item(s)')
                                : 'Offline mode • All edits are saved locally in SQLite',
                            style: AppTextStyles.caption,
                          ),
                        ),
                      ],
                    ),
                  )),
            Expanded(
              child: Obx(() {
                audits.version.value;
                final list = audits.drafts;
                if (list.isEmpty) {
                  return EmptyStateWidget(
                    title: 'No saved drafts',
                    message:
                        'Create a new audit and your progress will be saved locally automatically.',
                    icon: Iconsax.note_2,
                    action: CommonButton(
                      label: 'Create New Audit',
                      onPressed: audits.createNewAudit,
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                  itemCount: list.length + 1,
                  itemBuilder: (_, i) {
                    if (i == 0) {
                      return _ContinueDraftQuickAction(
                        audit: list.first,
                        progress: audits.progressOf(list.first),
                        onTap: () => audits.openForEdit(list.first),
                      );
                    }
                    final item = list[i - 1];
                    return _DraftCard(
                      audit: item,
                      progress: audits.progressOf(item),
                      onContinue: () => audits.openForEdit(item),
                      onDelete: () => _confirmDelete(audits, item),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(AuditController ctrl, AuditModel a) async {
    final ok = await ConfirmationDialog.show(
      title: 'Delete draft?',
      message:
          'Draft ${a.id} and its local section data will be permanently deleted.',
      confirmLabel: 'Delete',
      destructive: true,
    );
    if (ok) {
      await ctrl.deleteDraft(a);
    }
  }
}

class _DraftCard extends StatelessWidget {
  const _DraftCard({
    required this.audit,
    required this.progress,
    required this.onContinue,
    required this.onDelete,
  });

  final AuditModel audit;
  final int progress;
  final VoidCallback onContinue;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final siteName = audit.site.projectName.trim().isNotEmpty
        ? audit.site.projectName
        : (audit.site.siteId.trim().isNotEmpty
            ? audit.site.siteId
            : 'Untitled Audit');

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: CommonCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    siteName,
                    style: AppTextStyles.h3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                StatusBadge(audit.status),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'ID: ${audit.id}',
                    style: AppTextStyles.caption,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SyncStatusBadge(audit.syncStatus, compact: true),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 4,
              children: [
                _meta(
                  Iconsax.calendar_add,
                  'Created ${DateTimeUtils.formatDate(audit.createdAt)}',
                ),
                _meta(
                  Iconsax.clock,
                  'Modified ${DateTimeUtils.formatDate(audit.updatedAt)}',
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: progress / 100,
                      minHeight: 6,
                      backgroundColor: palette.primaryLight,
                      color: palette.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '$progress%',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: palette.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: CommonButton(
                    label: 'Continue Editing',
                    icon: Iconsax.edit_2,
                    onPressed: onContinue,
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.outlined(
                  tooltip: 'Delete Draft',
                  onPressed: onDelete,
                  icon: const Icon(Iconsax.trash, color: AppColors.error),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _meta(IconData icon, String text) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.textSecondary),
          const SizedBox(width: 4),
          Text(text, style: AppTextStyles.caption),
        ],
      );
}

class _ContinueDraftQuickAction extends StatelessWidget {
  const _ContinueDraftQuickAction({
    required this.audit,
    required this.progress,
    required this.onTap,
  });

  final AuditModel audit;
  final int progress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final siteName = audit.site.projectName.trim().isNotEmpty
        ? audit.site.projectName
        : (audit.site.siteId.trim().isNotEmpty
            ? audit.site.siteId
            : 'Untitled Audit');

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Ink(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  palette.primaryLight,
                  AppColors.tint(palette.primary, 0.08),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.tint(palette.primary, 0.35)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: palette.primary,
                  child: const Icon(
                    Iconsax.play_circle5,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'QUICK ACTION • CONTINUE DRAFT',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                          color: palette.primaryDark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        siteName,
                        style: AppTextStyles.h3,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${audit.id} • $progress% complete • Modified ${DateTimeUtils.formatDate(audit.updatedAt)}',
                        style: AppTextStyles.caption,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: palette.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Continue',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Iconsax.arrow_right_3, color: Colors.white, size: 14),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
