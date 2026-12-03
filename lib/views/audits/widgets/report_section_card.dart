import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';
import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

/// Standard titled container card for each graphical section in [AuditReportScreen].
class ReportSectionCard extends StatelessWidget {
  const ReportSectionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.child,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = AppColors.of(context);
    return RepaintBoundary(
      child: CommonCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: palette.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(title, style: AppTextStyles.h3),
                ),
              ],
            ),
            const SizedBox(height: 2),
            Text(subtitle, style: AppTextStyles.caption),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}
