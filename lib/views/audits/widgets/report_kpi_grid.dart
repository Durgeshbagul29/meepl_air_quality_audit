import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Responsive 2x2 / 4x1 KPI summary cards that animate from 0 to their values.
class ReportKpiGrid extends StatelessWidget {
  const ReportKpiGrid({
    super.key,
    required this.audits,
    required this.ctrl,
  });

  final List<AuditModel> audits;
  final AuditController ctrl;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    final avgProgress = audits.isEmpty
        ? 0
        : (audits.map(ctrl.progressOf).reduce((a, b) => a + b) / audits.length)
            .round();
    final totalDeficiencies =
        audits.fold<int>(0, (sum, a) => sum + a.deficiencyCount);
    final compliant = audits
        .where((a) => a.conclusion.selected == AppConstants.cCompliant)
        .length;
    final compliancePct =
        audits.isEmpty ? 0 : ((compliant / audits.length) * 100).round();

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, t, _) {
        return LayoutBuilder(
          builder: (context, c) {
            final cols = c.maxWidth >= 600 ? 4 : 2;
            const gap = AppSizes.cardRadiusSm;
            final w = (c.maxWidth - gap * (cols - 1)) / cols;

            Widget tile(
              String label,
              String value,
              IconData icon,
              Color color,
            ) =>
                SizedBox(
                  width: w,
                  child: CommonCard(
                    padding: const EdgeInsets.all(AppSizes.smMd),
                    showBorder: false,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(AppSizes.sm),
                          decoration: BoxDecoration(
                            color: AppColors.tint(color, 0.12),
                            borderRadius: BorderRadius.circular(AppSizes.cardRadiusSm),
                          ),
                          child: Icon(icon, size: AppSizes.iconSmMd, color: color),
                        ),
                        const SizedBox(width: AppSizes.cardRadiusSm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                value,
                                style: const TextStyle(
                                  fontSize: AppSizes.fontSizeLg,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                label,
                                style: const TextStyle(
                                  fontSize: AppSizes.fontSizeCaptionSm,
                                  color: AppColors.textSecondary,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );

            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                tile(
                  'Total Audits',
                  '${(audits.length * t).round()}',
                  Iconsax.clipboard_text,
                  palette.primary,
                ),
                tile(
                  'Avg Progress',
                  '${(avgProgress * t).round()}%',
                  Iconsax.chart_21,
                  AppColors.info,
                ),
                tile(
                  'Compliance Rate',
                  '${(compliancePct * t).round()}%',
                  Iconsax.tick_circle,
                  AppColors.success,
                ),
                tile(
                  'Deficiencies',
                  '${(totalDeficiencies * t).round()}',
                  Iconsax.warning_2,
                  AppColors.warning,
                ),
              ],
            );
          },
        );
      },
    );
  }
}
