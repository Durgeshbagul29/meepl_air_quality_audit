import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/audit_status.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge(this.status, {super.key, this.color});
  final String status;
  final Color? color;

  static Color colorFor(String s) {
    switch (s) {
      case AppConstants.stCompleted:
        return AppColors.successLight;
      case AppConstants.stSubmitted:
        return AppColors.primary;
      case 'Approved':
        return AppColors.darkGreen;
      case AppConstants.stInProgress:
        return AppColors.warning;
      case 'Rejected':
        return AppColors.error;
      case AppConstants.stDraft:
        return AppColors.textSecondary;
      case 'Signed':
        return AppColors.success;
      case 'Pending':
        return AppColors.warning;
      default:
        return AppColors.textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = color ??
        (status == AppConstants.stSubmitted
            ? AppColors.of(context).primary
            : colorFor(status));
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSizes.cardRadiusSm,
        vertical: AppSizes.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.tint(c, 0.12),
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusPill),
        border: Border.all(color: AppColors.tint(c, 0.35)),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: c,
          fontSize: AppSizes.fontSizeXs,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Displays backend synchronization status (`Saved Locally`, `Syncing`, `Synced`, `Sync Failed`).
class SyncStatusBadge extends StatelessWidget {
  const SyncStatusBadge(this.syncStatusKey, {super.key, this.compact = false});
  final String syncStatusKey;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final parsed = SyncStatus.fromString(syncStatusKey);
    final Color color;
    final IconData icon;
    switch (parsed) {
      case SyncStatus.synced:
        color = AppColors.success;
        icon = Iconsax.cloud_add;
        break;
      case SyncStatus.syncing:
        color = AppColors.of(context).primary;
        icon = Iconsax.refresh;
        break;
      case SyncStatus.failed:
        color = AppColors.error;
        icon = Iconsax.warning_2;
        break;
      case SyncStatus.pending:
        color = AppColors.warning;
        icon = Iconsax.document_upload;
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? AppSizes.sm : AppSizes.cardRadiusSm,
        vertical: compact ? AppSizes.xxs : AppSizes.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.tint(color, 0.10),
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusXXl),
        border: Border.all(color: AppColors.tint(color, 0.30)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: compact ? AppSizes.iconXs : AppSizes.iconSm,
            color: color,
          ),
          const SizedBox(width: AppSizes.xs),
          Text(
            parsed.displayLabel,
            style: TextStyle(
              color: color,
              fontSize: compact
                  ? AppSizes.fontSizeXxs
                  : AppSizes.fontSizeCaptionSm,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
