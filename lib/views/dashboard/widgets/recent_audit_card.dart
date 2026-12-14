import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/status_badge.dart';
import 'package:meepl_air_quality_audit/common/widgets/states/sync_status_badge.dart';

/// Audit summary card used on the dashboard and in the audit list.
class RecentAuditCard extends StatelessWidget {
  const RecentAuditCard({super.key, required this.audit, required this.progress, this.onTap, this.trailing});
  final AuditModel audit;
  final int progress;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final s = audit.site;
    final palette = AppColors.of(context);
    return CommonCard(
      onTap: onTap,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: Text(s.siteId.isEmpty ? 'Site ID pending' : s.siteId, style: AppTextStyles.h3, overflow: TextOverflow.ellipsis),
          ),
          StatusBadge(audit.status),
          if (trailing != null) trailing!,
        ]),
        const SizedBox(height: AppSizes.xs),
        Row(children: [
          Expanded(
            child: Text(s.projectName.isEmpty ? 'Project name pending' : s.projectName, style: AppTextStyles.body, overflow: TextOverflow.ellipsis),
          ),
          const SizedBox(width: AppSizes.sm),
          SyncStatusBadge(audit.syncStatus, compact: true),
        ]),
        const SizedBox(height: AppSizes.sm),
        Wrap(spacing: AppSizes.borderRadiusXl, runSpacing: AppSizes.xs, children: [
          _meta(Iconsax.document_code, audit.id),
          _meta(Iconsax.calendar_1, DateTimeUtils.formatDate(s.monitoringDate)),
          _meta(Iconsax.location, s.ward.isEmpty ? 'Ward —' : 'Ward ${s.ward}'),
          _meta(Iconsax.wind_2, s.auditType.isEmpty ? 'Type —' : s.auditType),
        ]),
        const SizedBox(height: AppSizes.cardRadiusSm),
        Row(children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.cardRadiusXs),
              child: LinearProgressIndicator(
                value: progress / 100,
                minHeight: AppSizes.xsSm,
                backgroundColor: palette.primaryLight,
                color: palette.primary,
              ),
            ),
          ),
          const SizedBox(width: AppSizes.cardRadiusSm),
          Text('$progress%', style: TextStyle(fontWeight: FontWeight.w700, color: palette.primary)),
        ]),
        if (audit.isSample)
          const Padding(
            padding: EdgeInsets.only(top: AppSizes.xsSm),
            child: Text(
              'Sample data',
              style: TextStyle(
                fontSize: AppSizes.fontSizeXxs,
                color: AppColors.textSecondary,
              ),
            ),
          ),
      ]),
    );
  }

  Widget _meta(IconData i, String t) => Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(i, size: AppSizes.fontSizeSm, color: AppColors.textSecondary),
        const SizedBox(width: AppSizes.xs),
        Text(t, style: AppTextStyles.caption),
      ]);
}
