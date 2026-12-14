import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/audit_status.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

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
